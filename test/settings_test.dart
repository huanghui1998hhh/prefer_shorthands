import 'dart:io';

import 'package:prefer_shorthands/settings.dart';
import 'package:test/test.dart';

void main() {
  group('Settings.loadFromAnalysisOptions', () {
    late Directory tempDir;

    setUp(() {
      tempDir = Directory.systemTemp.createTempSync('prefer_shorthands_test_');
    });

    tearDown(() {
      tempDir.deleteSync(recursive: true);
    });

    void writeOptions(String content) {
      File(
        '${tempDir.path}${Platform.pathSeparator}analysis_options.yaml',
      ).writeAsStringSync(content);
    }

    test('returns default settings when file does not exist', () {
      final settings = Settings.loadFromAnalysisOptions(tempDir.path);
      expect(settings.convertImplicitDeclaration, isFalse);
    });

    test('returns default settings when file is empty', () {
      writeOptions('');
      final settings = Settings.loadFromAnalysisOptions(tempDir.path);
      expect(settings.convertImplicitDeclaration, isFalse);
    });

    test(
      'returns default settings when prefer_shorthands section is missing',
      () {
        writeOptions('''
analyzer:
  exclude:
    - "**/*.g.dart"
''');
        final settings = Settings.loadFromAnalysisOptions(tempDir.path);
        expect(settings.convertImplicitDeclaration, isFalse);
      },
    );

    test('returns default settings when prefer_shorthands is not a map', () {
      writeOptions('''
prefer_shorthands: true
''');
      final settings = Settings.loadFromAnalysisOptions(tempDir.path);
      expect(settings.convertImplicitDeclaration, isFalse);
    });

    test('reads convert_implicit_declaration true', () {
      writeOptions('''
prefer_shorthands:
  convert_implicit_declaration: true
''');
      final settings = Settings.loadFromAnalysisOptions(tempDir.path);
      expect(settings.convertImplicitDeclaration, isTrue);
    });

    test('reads convert_implicit_declaration false', () {
      writeOptions('''
prefer_shorthands:
  convert_implicit_declaration: false
''');
      final settings = Settings.loadFromAnalysisOptions(tempDir.path);
      expect(settings.convertImplicitDeclaration, isFalse);
    });

    test(
      'defaults to false when convert_implicit_declaration has wrong type',
      () {
        writeOptions('''
prefer_shorthands:
  convert_implicit_declaration: "true"
''');
        final settings = Settings.loadFromAnalysisOptions(tempDir.path);
        expect(settings.convertImplicitDeclaration, isFalse);
      },
    );
  });
}
