import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

import '../../stores/comodity_store.dart';
import '../widgets/card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final store = Comodity();

  @override
  void initState() {
    store.goldCall("XAU");
    store.silverCall("XAG");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Page")),
      body: RefreshIndicator(
        onRefresh: () => store.refresh(),
        child: ListView(
          padding: .symmetric(horizontal: 10),
          children: [
            Row(
              children: [
                Expanded(child: CardWidget(store: store.goldApi)),
                Expanded(
                  /*
                  dengan dipakainya observer mobx jadi tau data observable mana
                  yang di pantau, jika berubah bisa langsung direbuild
                  */
                  child: Observer(
                    builder: (context) => CardWidget(store: store.silverApi),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
