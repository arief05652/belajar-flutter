import 'package:mobx/mobx.dart';

import '../services/comodity_service.dart';
import '../models/comodity_model.dart';

part 'comodity_store.g.dart';

class Comodity = _Comodity with _$Comodity;

abstract class _Comodity with Store {
  final _api = ComodityService();

  @observable
  ObservableFuture<ComodityModel>? goldApi;

  @observable
  ObservableFuture<ComodityModel>? silverApi;

  @action
  Future<void> goldCall(String type) async {
    print("[goldCall] $type");
    goldApi = ObservableFuture(_api.getComodity(type));
  }

  @action
  Future silverCall(String type) async {
    print("[silverCall] $type");
    silverApi = ObservableFuture(_api.getComodity(type));
  }

  @action
  Future<void> refresh() async {
    print("[refresh] onRefresh");
    await Future.wait([goldCall("XAU"), silverCall("XAG")]);
  }
}
