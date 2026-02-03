import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key, this.title});

  final String? title;

  @override
  Widget build(BuildContext context) {
    double witdhScreen = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text(title ?? "Profile Page"),
        // matikan back button
        automaticallyImplyLeading: false,

        // bikin back button manual dengan Navigator.pop
        leading: BackButton(
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: LayoutBuilder(
        builder: (context, BoxConstraints constraints) {
          return FractionallySizedBox(
            /*
            FractionallySizedBox: ini dipakai untuk memberikan persentase berapa lebar / tinggi
            widget untuk tampil dilayar (100% -> 1.0)

            bisa pakai media query: witdhScreen > 300 ? 1.0 : 0.5
            atau pakai layout builder: constraints.maxWidth > 300 ? 1.0 : 0.5

            kalo pake media query gabutuh widget layout builder
            */
            widthFactor: constraints.maxWidth > 300 ? 1.0 : 0.5,
            child: SingleChildScrollView(
              child: Column(
                spacing: 10,
                children: [
                  Text("Profile Page", style: TextStyle(fontSize: 40)),
                  /*
                      hero dipakai untuk membuat transisi halus saat transisi di berbeda page
                      akan tetapi kedua screen yang mau dipasangkan hero harus membungkusnya pakai Hero()
                      dan juga pakai tag yang sama
                      */
                  Padding(
                    padding: .symmetric(horizontal: 20),
                    child: Hero(
                      tag: "kucing1",
                      child: ClipRRect(
                        /*
                            ClipRRect: dipakai untuk memakaikan border radius ke semua widget
                            ClipOval: untuk membuat widget menjadi bulat/oval
                            ClipRect: membuat kotak sempurna dan memotong overflow
                            ClipPath: membuat custom design
                            */
                        borderRadius: .circular(10),
                        child: Image.network(
                          "https://img.freepik.com/free-photo/beautiful-domestic-cat-laying-fence_181624-43207.jpg?semt=ais_hybrid&w=740&q=80",
                        ),
                      ),
                    ),
                  ),
                  ElevatedButton(
                    child: Text("SnackBar"),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Ini SnackBar"),
                          behavior: .floating,
                        ),
                      );
                    },
                  ),
                  // VerticalDivider(): pakai ini kalau butuh vertical
                  Divider(color: Colors.white, thickness: 0.5),
                  ElevatedButton(
                    child: Text("Alert Dialog"),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            icon: Icon(Icons.local_hospital),
                            title: Text("alert title"),
                            content: Text("alert content"),
                            actions: [
                              FilledButton(
                                child: Text("close"),
                                // untuk close harus di pop
                                // karna alert sama kaya page baru
                                onPressed: () => Navigator.pop(context),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                  Padding(
                    padding: .symmetric(horizontal: 20),
                    child: Card(
                      /*
                          card bisa dipakai kalo mau bikin block kontent yang sudah di design
                          dari pada nyusun manual pakai container
                          */
                      color: Colors.white12,
                      child: Container(
                        width: double.infinity,
                        padding: .all(20),
                        child: Column(
                          crossAxisAlignment: .start,
                          children: [
                            Text(
                              "Title Card",
                              style: TextStyle(fontSize: 20, fontWeight: .w800),
                            ),
                            Text("Description Card"),
                          ],
                        ),
                      ),
                    ),
                  ),
                  /*
                      FittedBox dipakai saat ingin menyesuai kan widget yang kelebihan / overflow
                      jadi dengan memakai ini bisa dipaksa menyesuaikan layar agar tidak kelebihan
                      */
                  FittedBox(
                    child: Padding(
                      padding: .all(20),
                      child: Text(
                        "Muhammad Arief Minardi",
                        style: TextStyle(
                          fontSize: 30,
                          letterSpacing: 10,
                          fontWeight: .bold,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: .symmetric(horizontal: 10),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 2,
                          // flex: dipakai jika ingin membuat child nya jadi lebih besar
                          //  dari Expanded class lainnya
                          child: Container(
                            alignment: .center,
                            color: Colors.grey,
                            height: 30,
                            child: Text("Expanded"),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            alignment: .center,
                            color: Colors.orange,
                            height: 30,
                            child: Text("Expanded"),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Divider(thickness: 2),
                  Padding(
                    padding: .symmetric(horizontal: 10),
                    child: Row(
                      children: [
                        // ini akan menjadi aneh karna Flexible mengambil 4 flex dan
                        // Expanded mengambil 1 default nya dikarnakan Flexible cuman menyesuaikan lebar
                        // dari child nya oleh karna itu row akan menyisakan ruang blank di sisa row nya dan
                        // Expanded makin kecil
                        Flexible(
                          flex: 4,
                          child: Container(
                            color: Colors.orange,
                            height: 30,
                            child: Text("Flexible"),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            alignment: .center,
                            color: Colors.grey,
                            height: 30,
                            child: Text("Expanded"),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
