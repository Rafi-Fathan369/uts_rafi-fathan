import 'package:flutter/material.dart';
import 'form_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String nama = "";
  String email = "";
  String umur = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Halaman 1 - Home")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // CARD DATA
            Card(
              elevation: 6,
              shadowColor: Colors.tealAccent.withOpacity(0.3),
              color: Colors.grey[850],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Data Pengguna:",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // PLACEHOLDER JIKA BELUM ADA DATA
                    if (nama.isEmpty && email.isEmpty && umur.isEmpty)
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey[800],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.info_outline, color: Colors.white60),
                            SizedBox(width: 10),
                            Text(
                              "Data belum diisi.",
                              style: TextStyle(color: Colors.white60),
                            ),
                          ],
                        ),
                      ),

                    if (nama.isNotEmpty) ...[
                      Row(
                        children: [
                          const Text(
                            "Nama:  ",
                            style: TextStyle(color: Colors.white70),
                          ),
                          Text(nama),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Text(
                            "Email:  ",
                            style: TextStyle(color: Colors.white70),
                          ),
                          Text(email),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Text(
                            "Umur:  ",
                            style: TextStyle(color: Colors.white70),
                          ),
                          Text(umur),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              icon: const Icon(Icons.edit),
              label: const Text("Buka Form Input"),
              onPressed: () async {
                final hasil = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const FormPage()),
                );

                if (hasil != null) {
                  setState(() {
                    nama = hasil['nama'];
                    email = hasil['email'];
                    umur = hasil['umur'];
                  });

                  //  SNACKBAR FEEDBACK
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Data berhasil diterima: ${hasil['nama']}"),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
