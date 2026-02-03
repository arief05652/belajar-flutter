import 'package:flutter/material.dart';
import 'package:mobx/mobx.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:currency_formatter/currency_formatter.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../models/comodity_model.dart';

class CardWidget extends StatelessWidget {
  const CardWidget({super.key, required this.store});

  final ObservableFuture<ComodityModel>? store;

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) {
        final future = store;

        if (future == null) {
          return const SizedBox();
        }

        switch (future.status) {
          case FutureStatus.pending:
            return Skeletonizer(
              child: SizedBox(
                height: 130,
                child: Card(
                  clipBehavior: .antiAlias,
                  child: Column(
                    children: [
                      Container(
                        height: 30,
                        alignment: .center,
                        color: Colors.white12,
                        child: Text(
                          "amsdnasdn",
                          style: TextStyle(fontSize: 20, fontWeight: .bold),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          alignment: .center,
                          child: Text(
                            "aklsdmaslkdm",
                            style: TextStyle(fontSize: 25),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );

          case FutureStatus.rejected:
            return const Center(child: Text("Failed to load"));

          case FutureStatus.fulfilled:
            final data = future.value!;
            final price = CurrencyFormatter.format(
              data.price,
              CurrencyFormat.usd,
            );

            return SizedBox(
              height: 130,
              child: Card(
                clipBehavior: .antiAlias,
                child: Column(
                  children: [
                    Container(
                      height: 30,
                      alignment: .center,
                      color: Colors.white12,
                      child: Text(
                        data.name,
                        style: TextStyle(fontSize: 20, fontWeight: .bold),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        alignment: .center,
                        child: Text(price, style: TextStyle(fontSize: 25)),
                      ),
                    ),
                  ],
                ),
              ),
            );
        }
      },
    );
  }
}
