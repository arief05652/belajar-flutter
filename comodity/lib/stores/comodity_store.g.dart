// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comodity_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$Comodity on _Comodity, Store {
  late final _$goldApiAtom = Atom(name: '_Comodity.goldApi', context: context);

  @override
  ObservableFuture<ComodityModel>? get goldApi {
    _$goldApiAtom.reportRead();
    return super.goldApi;
  }

  @override
  set goldApi(ObservableFuture<ComodityModel>? value) {
    _$goldApiAtom.reportWrite(value, super.goldApi, () {
      super.goldApi = value;
    });
  }

  late final _$silverApiAtom = Atom(
    name: '_Comodity.silverApi',
    context: context,
  );

  @override
  ObservableFuture<ComodityModel>? get silverApi {
    _$silverApiAtom.reportRead();
    return super.silverApi;
  }

  @override
  set silverApi(ObservableFuture<ComodityModel>? value) {
    _$silverApiAtom.reportWrite(value, super.silverApi, () {
      super.silverApi = value;
    });
  }

  late final _$goldCallAsyncAction = AsyncAction(
    '_Comodity.goldCall',
    context: context,
  );

  @override
  Future<void> goldCall(String type) {
    return _$goldCallAsyncAction.run(() => super.goldCall(type));
  }

  late final _$silverCallAsyncAction = AsyncAction(
    '_Comodity.silverCall',
    context: context,
  );

  @override
  Future<dynamic> silverCall(String type) {
    return _$silverCallAsyncAction.run(() => super.silverCall(type));
  }

  @override
  String toString() {
    return '''
goldApi: ${goldApi},
silverApi: ${silverApi}
    ''';
  }
}
