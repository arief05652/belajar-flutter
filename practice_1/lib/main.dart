import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark, // tema
      theme: ThemeData(
        // settingan light mode
        appBarTheme: AppBarTheme(backgroundColor: Color(0XFFFF9B51)),
      ),
      darkTheme: ThemeData(
        // settingan dark mode
        appBarTheme: AppBarTheme(backgroundColor: Color(0XFF30364F)),
        brightness: .dark,
      ),
      home: MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int currentIndex = 0;

  List<Widget> pages = [homePage(), profilePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Flutter Dasar"),
        // leading: IconButton(icon: Icon(Icons.no_accounts), onPressed: () {}),
        backgroundColor: Theme.of(context)
            .appBarTheme
            .backgroundColor, // mengambil tema dari theme data global material app
        actions: [
          IconButton(icon: Icon(Icons.add_ic_call_outlined), onPressed: () {}),
        ],
      ),
      drawer: Drawer(
        child: SafeArea(
          child: Column(
            children: [
              ListTile(title: Text("Drawer"), tileColor: Colors.amber),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.amber,
        currentIndex: currentIndex,
        onTap: (value) {
          setState(() {
            currentIndex = value;
            print("Index: $currentIndex");
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print("from Fab");
        },
        child: Icon(Icons.plus_one),
      ),
      body: pages[currentIndex],
    );
  }
}

// halaman profile
Center profilePage() {
  return Center(child: Text("Profile Page", style: TextStyle(fontSize: 40)));
}

// halaman home
Column homePage() {
  return Column(
    spacing: 10,
    children: [
      Container(
        width: double.infinity,
        padding: .symmetric(vertical: 10),
        color: Colors.deepOrangeAccent,
        child: Column(
          // kolom
          // crossAxisAlignment: .start,
          // mainAxisAlignment: .center,
          mainAxisSize: .min,
          spacing: 10,
          children: [
            Container(
              padding: .all(10),
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                color: Colors.blueGrey,
                borderRadius: .circular(10),
              ),
              child: Center(
                child: Text(
                  "ini Container dengan border radius",
                  textAlign: .center,
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
            Stack(
              // stack bertumpuk
              alignment: .center,
              children: [
                Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    borderRadius: .circular(10),
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: NetworkImage("https://picsum.photos/200/300"),
                    ),
                  ),
                ),
                Text(
                  "ini container dengan\nstack dan image",
                  style: TextStyle(color: Colors.white),
                  textAlign: .center,
                ),
              ],
            ),
          ],
        ),
      ),
      Container(
        width: double.infinity,
        padding: .symmetric(vertical: 10),
        color: Colors.deepOrangeAccent,
        child: Row(
          // row
          // crossAxisAlignment: .start,
          mainAxisAlignment: .center,
          mainAxisSize: .min,
          spacing: 10,
          children: [
            Container(
              padding: .all(10),
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                color: Colors.blueGrey,
                borderRadius: .circular(10),
              ),
              child: Center(
                child: Text(
                  "ini Container dengan border radius",
                  textAlign: .center,
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
            Container(
              height: 100,
              width: 100,
              color: Colors.black26,
              child: Icon(Icons.airplane_ticket, size: 50),
            ),
          ],
        ),
      ),
      Container(
        width: 200,
        padding: .symmetric(vertical: 10),
        child: ListTile(
          title: Text("List tile title"),
          tileColor: Colors.grey,
          hoverColor: Colors.blueAccent,
          onTap: () {
            print("List Tile clicked");
          },
        ),
      ),
      Padding(
        padding: .symmetric(horizontal: 40),
        child: Wrap(
          // digunakan untuk membungkus widget yang overflow
          children: [
            Text(
              "aksmdalskmdlaskmdalsdmasldmasldaskd,aslkdalsdkmalsdmlasdmlasmdlaksmdlakmsdlka",
              textAlign: .center,
            ),
          ],
        ),
      ),
    ],
  );
}
