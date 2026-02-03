// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'counter_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$Counter on _Counter, Store {
  Computed<String>? _$nilaiComputed;

  @override
  String get nilai => (_$nilaiComputed ??= Computed<String>(
    () => super.nilai,
    name: '_Counter.nilai',
  )).value;

  late final _$countAtom = Atom(name: '_Counter.count', context: context);

  @override
  int get count {
    _$countAtom.reportRead();
    return super.count;
  }

  @override
  set count(int value) {
    _$countAtom.reportWrite(value, super.count, () {
      super.count = value;
    });
  }

  late final _$personsAtom = Atom(name: '_Counter.persons', context: context);

  @override
  ObservableFuture<List<UsersModel>>? get persons {
    _$personsAtom.reportRead();
    return super.persons;
  }

  @override
  set persons(ObservableFuture<List<UsersModel>>? value) {
    _$personsAtom.reportWrite(value, super.persons, () {
      super.persons = value;
    });
  }

  late final _$getUsersAsyncAction = AsyncAction(
    '_Counter.getUsers',
    context: context,
  );

  @override
  Future<void> getUsers() {
    return _$getUsersAsyncAction.run(() => super.getUsers());
  }

  late final _$_CounterActionController = ActionController(
    name: '_Counter',
    context: context,
  );

  @override
  void increment() {
    final _$actionInfo = _$_CounterActionController.startAction(
      name: '_Counter.increment',
    );
    try {
      return super.increment();
    } finally {
      _$_CounterActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
count: ${count},
persons: ${persons},
nilai: ${nilai}
    ''';
  }
}
