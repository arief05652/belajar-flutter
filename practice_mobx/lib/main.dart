import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:mobx/mobx.dart';

import 'models/users_model.dart';

import 'store/counter_store.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Screen(title: "Belajar MobX"),
    );
  }
}

class Screen extends StatefulWidget {
  const Screen({super.key, required this.title});

  final String title;

  @override
  State<Screen> createState() => _ScreenState();
}

class _ScreenState extends State<Screen> {
  final counter = Counter();

  late ReactionDisposer autorunDispose;
  ReactionDisposer? whenDisposer;
  late ReactionDisposer reactionDispose;

  /*
  3 jenis Reaction di mobx yang berguna
    1. Autorun: ketika di init akan selalu aktif, bisa memory leaks jika lupa dispose.
    2. When: hanya aktif 1 kali jika suatu kondisi terpenuhi dan akan self dispose, untuk jaga2 harus
            jika self dispose tidak bekerja bikin dispose manual.
    3. Reaction: sama seperti Autorun tetapi dengan Reaction bisa memantau data spesifik saja.
  */

  @override
  void initState() {
    // autorun
    autorunDispose = autorun((_) {
      print("[Counter]: watch - ${counter.count}");
    });

    // when
    whenDisposer = when((_) => counter.count == 5, () {
      return print("[Counter]: watch when");
    });

    // reaction
    reactionDispose = reaction((_) => counter.count, (int count) {
      if (count % 2 == 0) {
        print("[Counter]: reaction - ${counter.count} % 2 == 0");
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    // autorun dispose
    autorunDispose();

    // autorun dispose
    whenDisposer?.call();

    // reaction dispose
    reactionDispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title), backgroundColor: Colors.grey),
      body: Center(
        child: Column(
          children: [
            Observer(
              builder: (_) => Text(
                counter.count.toString(),
                style: TextStyle(fontSize: 30),
              ),
            ),
            Expanded(
              child: Observer(
                builder: (_) {
                  final future = counter.persons;

                  if (future == null) return Text("Tekan tombol untuk load");

                  switch (future.status) {
                    case FutureStatus.pending:
                      return Center(child: CircularProgressIndicator());

                    case FutureStatus.rejected:
                      return Text("API rejected: ${future.error}");

                    case FutureStatus.fulfilled:
                      final List<UsersModel> users = future.result;
                      return ListView.builder(
                        itemCount: users.length,
                        itemBuilder: (context, index) {
                          final user = users[index];
                          return Text(user.name);
                        },
                      );
                  }
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          counter.increment();
          counter.getUsers();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
