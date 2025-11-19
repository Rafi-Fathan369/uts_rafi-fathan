import 'package:flutter/material.dart';

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final formKey = GlobalKey<FormState>();

  final namaCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final umurCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Form Input")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              // NAMA
              TextFormField(
                controller: namaCtrl,
                decoration: const InputDecoration(
                  labelText: "Nama",
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value!.isEmpty) return "Nama wajib diisi";
                  if (value.length < 3) return "Minimal 3 huruf";
                  return null;
                },
              ),
              const SizedBox(height: 12),

              // EMAIL
              TextFormField(
                controller: emailCtrl,
                decoration: const InputDecoration(
                  labelText: "Email",
                  prefixIcon: Icon(Icons.email),
                ),
                validator: (value) {
                  if (value!.isEmpty) return "Email wajib diisi";
                  if (!value.contains("@")) return "Email harus mengandung '@'";
                  return null;
                },
              ),
              const SizedBox(height: 12),

              // UMUR
              TextFormField(
                controller: umurCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Umur",
                  prefixIcon: Icon(Icons.numbers),
                ),
                validator: (value) {
                  if (value!.isEmpty) return "Umur wajib diisi";
                  final number = int.tryParse(value);
                  if (number == null || number <= 0)
                    return "Umur harus angka positif";
                  return null;
                },
              ),

              const SizedBox(height: 20),

              // BUTTON KIRIM
              ElevatedButton.icon(
                icon: const Icon(Icons.send),
                label: const Text("Kirim"),
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Form valid! Mengirim data..."),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );

                    Navigator.pop(context, {
                      "nama": namaCtrl.text,
                      "email": emailCtrl.text,
                      "umur": umurCtrl.text,
                    });
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
