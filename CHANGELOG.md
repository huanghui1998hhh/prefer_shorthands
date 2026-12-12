## 0.5.0

- **Breaking:** Support `analyzer` 13 and 14 (`>=13.0.0 <15.0.0`), `analyzer_plugin` `^0.14.9`, and `analysis_server_plugin` `^0.3.15`, adapting to the `analyzer 13.0.0` AST changes. [#28](https://github.com/huanghui1998hhh/prefer_shorthands/issues/28).

## 0.4.9

- Support `analyzer` 10, 11, and 12 (`>=8.0.0 <13.0.0`) and `analyzer_plugin` 0.14 (`>=0.13.10 <0.15.0`). [#28](https://github.com/huanghui1998hhh/prefer_shorthands/issues/28).

## 0.4.8

- Skip converting implicit local variable declarations when `omit_local_variable_types` is enabled to avoid fix loops [#25](https://github.com/huanghui1998hhh/prefer_shorthands/issues/25).

## 0.4.7

- Fix `factory constructors` with **body return** displayed warning that should not appeared.  [#21](https://github.com/huanghui1998hhh/prefer_shorthands/issues/21).

## 0.4.6

- Adapt return `Future` [#19](https://github.com/huanghui1998hhh/prefer_shorthands/issues/19).

## 0.4.5

- Allow `analyzer9.0`.

## 0.4.4

- Remove a output statements that may cause the analyze server to crash.
- Adapt `getter` [#16](https://github.com/huanghui1998hhh/prefer_shorthands/issues/16).
- Adapt `Record` [#15](https://github.com/huanghui1998hhh/prefer_shorthands/issues/15).
- Enhance return type check for `Iterable`/`Map`/`Record`.

## 0.4.3

- Adapt `List` and `Set`.
- Adapt `Map`.
- Adapt operator `!=`.
- Add case `DefaultFormalParameter` ([#8](https://github.com/huanghui1998hhh/prefer_shorthands/issues/8)).
- Fix case when assignment to `dynamic`, like `<String, dynamic>{}..**['a'] = Foo.a**` ([#11](https://github.com/huanghui1998hhh/prefer_shorthands/issues/11)).
- Add case `returnStatement` and `returnExpression` ([#9](https://github.com/huanghui1998hhh/prefer_shorthands/issues/9)).
- Fix case `subtype_prefix_in_supertype_context` (see test file).

## 0.4.2

- Fix `Size(100, 100) > Size.zero` be wrong marning, the opearator `>` required righthand type is `Size`'s Base Class, so here can't use shorthand.
A similar situation is operator `??`.
- Fix `bugDog(Animal.dog());`, `.dog` is `Animal`'s constructor, but function need a `Dog`, so here can't use shorthand.

## 0.4.1

- Fix [#5](https://github.com/huanghui1998hhh/prefer_shorthands/issues/5)

## 0.4.0

- Add more case.
- Optimized code.
- Improved testing.

## 0.3.3

- Chore

## 0.3.2

- Fix quick-fix case:

```dart
class Animal {
    static Dog dog => ...;
}
class Dog extends Animal{}

void main() {
    final animal = Animal.dog; // wrong quick-fix to `final Dog animal = .dog;`
}
```

- The assignment behavior will now be correctly detected.

## 0.3.1

- Support settings `convert_implicit_declaration`, defaults to `false`.

## 0.3.0+1

- Fix.

## 0.3.0

- Fix case `borderRadius: BorderRadius.all(.circular(16)),`

## 0.2.0

- Fix case:

```dart
class Animal {}
class Dog extends Animal{
    static Dog husky() => ...;
}

void foo(Animal animal){}

void main() {
    foo(Dog.husky()); // should not warning
}
```

## 0.1.0+1

- Update `README.md`.

## 0.1.0

- Fix analyze argument list.

## 0.0.1+1

- Fix.

## 0.0.1

- Warning when not use dot shorthands!
