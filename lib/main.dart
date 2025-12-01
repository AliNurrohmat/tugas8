import 'package:flutter/material.dart';
import 'package:tugas8/tema_model.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(ChangeNotifierProvider(create: (context) => Tema(), child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<Tema>(
      builder: (context, value, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData.light(useMaterial3: true),
          darkTheme: ThemeData.dark(useMaterial3: true),
          themeMode: value.tema,
          home: Homepages(),
        );
      },
    );
  }
}

class Homepages extends StatelessWidget {
  Homepages({super.key});

  final TextEditingController namaCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final pro = Provider.of<Tema>(context);

    namaCtrl.text = pro.namaPengguna; // Set nama jika sudah tersimpan

    return Scaffold(
      appBar: AppBar(
        title: const Text("Pengaturan Tema & Nama Pengguna"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ===================== NAMA PENGGUNA =====================
            TextField(
              controller: namaCtrl,
              decoration: InputDecoration(
                labelText: "Masukkan Nama Pengguna",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                final pr = Provider.of<Tema>(context, listen: false);
                pr.simpanNama(namaCtrl.text);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Nama berhasil disimpan!")),
                );
              },
              child: Text("Simpan Nama"),
            ),

            const SizedBox(height: 30),

            // ===================== PENGATURAN TEMA =====================
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Tema Gelap"),
                const SizedBox(width: 10),
                Switch(
                  value: pro.temaGelap,
                  onChanged: (value) {
                    final pr = Provider.of<Tema>(context, listen: false);
                    pr.saklar(value);
                  },
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ===================== TAMPILKAN NAMA =====================
            if (pro.namaPengguna.isNotEmpty)
              Text(
                "Selamat datang, ${pro.namaPengguna}!",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
          ],
        ),
      ),
    );
  }
}
