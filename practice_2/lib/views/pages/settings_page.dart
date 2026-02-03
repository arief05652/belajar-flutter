import 'package:flutter/material.dart';

import '../../states/pages_notifier.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Setting Page")),
      body: SingleChildScrollView(
        padding: .symmetric(vertical: 20),
        child: Center(
          child: Column(
            mainAxisAlignment: .center,
            children: [
              ValueListenableBuilder(
                valueListenable: checkNotifierWithNoTriste,
                builder: (_, bool value, child) => CheckboxListTile(
                  title: Text("Checkbox dengan text"),
                  value: value,
                  onChanged: (value) {
                    checkNotifierWithNoTriste.value = value!;
                    print("Notif: ${checkNotifierWithNoTriste.value}");
                  },
                ),
              ),

              ValueListenableBuilder<bool?>(
                valueListenable: checkNotifierWithTriste,
                builder: (_, bool? value, child) => Checkbox(
                  tristate:
                      true, // null, bisa dipakai untuk memilih semua dari sekumpulan checkbox
                  value: value,
                  onChanged: (value) {
                    checkNotifierWithTriste.value = value;
                    print("Notif: ${checkNotifierWithTriste.value}");
                  },
                ),
              ),

              Text("SettingsPage", style: TextStyle(fontSize: 50)),
              IconButton(
                onPressed: () {
                  themeModeNotifier.value = !themeModeNotifier.value;
                },
                icon: ValueListenableBuilder(
                  valueListenable: themeModeNotifier,
                  builder: (context, bool isDark, child) {
                    return Icon(isDark ? Icons.light_mode : Icons.dark_mode);
                  },
                ),
              ),
              SizedBox(height: 20),
              Padding(
                padding: .symmetric(horizontal: 20),
                /*
                kalo mau ada efek ketika berinteraksi pakai "InkWell"
                kalo mau tanpa efek pakai "GestureDetector"
                */
                child: InkWell(
                  splashColor: Colors.blue,
                  splashFactory: InkRipple.splashFactory,
                  onTap: () => debugPrint("[InkWell] tapped"),
                  child: Container(
                    alignment: .center,
                    height: 200,
                    width: double.infinity,
                    color: Colors.white12,
                    child: Text("Ink Well", style: TextStyle(fontSize: 30)),
                  ),
                ),
              ),
              // Button
              BackButton(),
              CloseButton(),
              FilledButton(child: Text("Filled Button"), onPressed: () {}),
              SizedBox(height: 10),
              ElevatedButton(child: Text("Elevated Button"), onPressed: () {}),
              SizedBox(height: 10),
              TextButton(child: Text("Filled button"), onPressed: () {}),
              SizedBox(height: 10),
              OutlinedButton(child: Text("Filled button"), onPressed: () {}),
              SizedBox(height: 10),
              // dropdown
              ValueListenableBuilder<String>(
                valueListenable: dropDownNotifier,
                builder: (context, String value, child) {
                  return DropdownButton<String>(
                    value: value,
                    onChanged: (value) {
                      dropDownNotifier.value = value!;
                      debugPrint("[DropDowm] ${dropDownNotifier.value}");
                    },
                    items: [
                      DropdownMenuItem(value: "1", child: Text("Choose 1")),
                      DropdownMenuItem(value: "2", child: Text("Choose 2")),
                      DropdownMenuItem(value: "3", child: Text("Choose 3")),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
