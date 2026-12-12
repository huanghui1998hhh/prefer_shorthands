import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/dart/analysis/analysis_context.dart';
import 'package:analyzer/file_system/file_system.dart';
import 'package:analyzer/source/file_source.dart';
import 'package:analyzer/source/source.dart';
import 'package:yaml/yaml.dart';

/// Whether [ruleName] is enabled and its diagnostics are visible for this library.
bool isLintRuleEnabled(RuleContext context, String ruleName) {
  final analysisContext = context.libraryElement?.session.analysisContext;
  if (analysisContext == null) return false;

  final file = context.definingUnit.file;
  final options = analysisContext.getAnalysisOptionsForFile(file);

  // The analyzer merges analyzer.errors across includes and treats both
  // "ignore" and false as suppression. A severity here cannot enable a lint.
  final code = ruleName.toLowerCase();
  for (final processor in options.errorProcessors) {
    if (processor.code.toLowerCase() != code) continue;
    if (processor.severity == null) return false;
    break;
  }

  if (options.isLintEnabled(ruleName)) return true;

  // The plugin isolate doesn't register the SDK's lint rules, so a false
  // result can also mean that the rule is missing from its registry.
  final rules = _configuredRules[options] ??= _readRules(
    analysisContext,
    file.parent,
  );
  return rules.contains(ruleName);
}

// Libraries sharing an analysis options object also share its configuration.
// The cache expires with that object when the analyzer reloads the options.
final _configuredRules = Expando<Set<String>>();

Set<String> _readRules(AnalysisContext context, Folder folder) {
  final sourceFactory = context.contextRoot.workspace.createSourceFactory(
    null,
    null,
  );
  final visited = <Source>{};
  final enabled = <String>{};

  void apply(Source source) {
    // Apply each source once, even when multiple includes share a base.
    // Reapplying the base could undo an override in an earlier include.
    if (!visited.add(source)) return;
    final yaml = _readYaml(source);
    if (yaml == null) return;

    final includes = switch (yaml['include']) {
      final String value => [value],
      final YamlList values => values.whereType<String>(),
      _ => const <String>[],
    };
    for (final uri in includes) {
      final included = sourceFactory.resolveUri(source, uri);
      if (included != null) apply(included);
    }

    _applyRules(yaml, enabled);
  }

  for (final parent in folder.withAncestors) {
    final resource = parent.getChild('analysis_options.yaml');
    if (resource is File && resource.exists) {
      apply(FileSource(resource));
      break;
    }
  }
  return enabled;
}

void _applyRules(YamlMap yaml, Set<String> enabled) {
  final linter = yaml['linter'];
  if (linter is! YamlMap) return;
  final rules = linter['rules'];
  if (rules is YamlList) {
    enabled.addAll(rules.whereType<String>());
  } else if (rules is YamlMap) {
    for (final entry in rules.entries) {
      final name = entry.key;
      if (name is! String) continue;
      switch (entry.value) {
        case true || 'info' || 'warning' || 'error':
          enabled.add(name);
        case false:
          enabled.remove(name);
      }
    }
  }
}

YamlMap? _readYaml(Source source) {
  try {
    final yaml = loadYaml(source.contents.data);
    return yaml is YamlMap ? yaml : null;
  } on FileSystemException {
    return null;
  } on YamlException {
    return null;
  }
}
