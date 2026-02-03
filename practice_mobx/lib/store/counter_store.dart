import 'package:mobx/mobx.dart';

import '../models/users_model.dart';
import '../services/users_service.dart';

/*
part ini adalah file hasil generate dari build runner
nama file nya harus sama dengan tempat asalnya berada
bedanya hanya dengan menambahkan ".g" di ekstensi nya

Example running a runner:
  dart run build_runner watch
*/
part 'counter_store.g.dart';

class Counter = _Counter with _$Counter;

abstract class _Counter with Store {
  /*
  dengan "@observable" akan memantau nilai jika ada perubahan

  bisa pakai "@readonly" jika ingin mencegah data di ubah dari
  luar, akan tetapi dari dalam store nya harus dipakai.
  */
  @observable
  int count = 0;

  /*
  dengan "@action" digunakan untuk ui berinteraksi dan
  melakukan perubahan pada variable yang dipantau
  */
  @action
  void increment() => count++;

  /*
  dengan "@computed" akan menghitung nilai dari observable yang berubah aja
  dan yang tidak berubah akan dibaca ulang dari cache
  */
  @computed
  String get nilai => "Nilai sekarang: $count";

  /*
  ObservableList<type> berguna untuk memantau data list
  ObservableSet<type> berguna untuk memantau data set yang tidak ada duplikat
  ObservableMap<key, value>  berguna untuk memantau data map

  kenapa ga langsung pakai "List" karna observer gatau kalo list ada update,
  sama kaya tipe collections lain nya.
  */
  ObservableList<List<UsersModel>>? users;

  /*
  ObservableFuture<type> digunakan untuk memantau perubahan
  ObservableStream<type> digunakan untuk memantau dan menyimpan data stream
  */
  @observable
  ObservableFuture<List<UsersModel>>? persons;
  ObservableStream<dynamic>? isOnline;

  // call API
  final UsersService userService = UsersService();

  @action
  Future<void> getUsers() async {
    persons = ObservableFuture(userService.getUsers());
  }
}
