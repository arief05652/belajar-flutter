import 'package:flutter/material.dart';

import '../../states/pages_notifier.dart';
import './profile_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    // tempat menyimpan data field
    TextEditingController controller = TextEditingController();

    // scroll simple, jangan dipakai untuk render banyak list
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Page"),
        actionsPadding: .only(right: 10),
        actions: [
          GestureDetector(
            child: CircleAvatar(
              backgroundImage: AssetImage('assets/photo.jpg'),
            ),
            onTap: () {
              // navigasi ke page baru
              // jika mau navigasi tetapi mau juga menghapus page sebelumnya
              // bisa pakai pushReplacement
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return ProfilePage(title: "send data");
                  },
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        /*
      key: dipakai diwidget ketika ingin dibikin unik dan tetap jaga state
      tanpa key flutter cuman baca dari urutan list
      */
        key: Key("jaga state"),
        padding: .symmetric(vertical: 20),
        child: Center(
          child: Column(
            mainAxisAlignment: .center,
            children: [
              Padding(
                padding: .symmetric(horizontal: 20),
                child: TapRegion(
                  onTapOutside: (event) {
                    /*
                    ini akan bekerja ketika user klik diluar dari area child nya
                    dan yang dibawah ini menjalankan fungsi unfocus ketika user sedang
                    mengetik lalu menurunkan keyboard.
                    */
                    FocusScope.of(context).unfocus();
                  },
                  child: Column(
                    spacing: 5,
                    children: [
                      TextField(
                        controller: controller,
                        textInputAction: .next,
                        decoration: InputDecoration(
                          labelText: "Text Field 1",
                          // Border saat tidak ditekan
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: Colors.amber,
                              width: 1,
                            ),
                          ),
                          // Border saat user sedang mengetik (Fokus)
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: Colors.orange,
                              width: 2,
                            ),
                          ),
                          // Background dalam TextField
                          filled: true,
                          fillColor: Colors.amber.withValues(alpha: 0.1),
                        ),
                        // ketika enter diklik jalankan ini
                        // onSubmitted: (value) {
                        //   textFieldNotifier.value = value;
                        // },
                      ),
                      TextField(
                        textInputAction: .done,
                        decoration: InputDecoration(
                          labelText: "Text Field 2",
                          // Border saat tidak ditekan
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: Colors.amber,
                              width: 1,
                            ),
                          ),
                          // Border saat user sedang mengetik (Fokus)
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: Colors.orange,
                              width: 2,
                            ),
                          ),
                          // Background dalam TextField
                          filled: true,
                          fillColor: Colors.amber.withValues(alpha: 0.1),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              ValueListenableBuilder(
                valueListenable: textFieldNotifier,
                builder: (context, String value, child) {
                  return Text(
                    (value.isEmpty && value == "") ? "HomePage" : value,
                    style: TextStyle(fontSize: 50),
                  );
                },
              ),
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
              ValueListenableBuilder(
                valueListenable: switchNotifier,
                builder: (context, bool value, child) {
                  // .adaptive ada diberbagai widget untuk menyesuaikan dengan
                  // perangkat yg dipakai antara ios/android
                  return Switch.adaptive(
                    // bisa pake title dan tidak konsep nya mirip kaya checkbox
                    thumbIcon: thumbIcon,
                    onChanged: (value) {
                      switchNotifier.value = value;
                    },
                    value: value,
                  );
                },
              ),
              ValueListenableBuilder<double>(
                valueListenable: sliderNotifier,
                builder: (context, double value, child) {
                  return Slider(
                    value: value,
                    onChanged: (value) {
                      sliderNotifier.value = value;
                      debugPrint("[Slider] $value");
                    },
                  );
                },
              ),
              Hero(
                tag: "kucing1",
                child: Image.network(
                  "https://img.freepik.com/free-photo/beautiful-domestic-cat-laying-fence_181624-43207.jpg?semt=ais_hybrid&w=740&q=80",
                ),
              ),
              SizedBox(height: 20),
              Image.network(
                "https://img.freepik.com/free-photo/beautiful-domestic-cat-laying-fence_181624-43207.jpg?semt=ais_hybrid&w=740&q=80",
              ),
            ],
          ),
        ),
      ),
    );
  }
}

const WidgetStateProperty<Icon> thumbIcon = WidgetStateProperty<Icon>.fromMap(
  <WidgetStatesConstraint, Icon>{
    WidgetState.selected: Icon(Icons.check),
    WidgetState.any: Icon(Icons.close),
  },
);
