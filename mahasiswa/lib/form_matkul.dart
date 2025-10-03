import 'package:flutter/material.dart';

class FormMatkulPage extends StatelessWidget {
  const FormMatkulPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Mata Kuliah')),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: MatkulForm(),
      ),
    );
  }
}

class MatkulForm extends StatefulWidget {
  const MatkulForm({super.key});

  @override
  State<MatkulForm> createState() => _MatkulFormState();
}

class _MatkulFormState extends State<MatkulForm> {
  final _formKey = GlobalKey<FormState>();
  String _kodeMatkul = '';
  String _namaMatkul = '';
  int _sksMatkul = 0; // Menggunakan integer untuk SKS

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      // Logic untuk memproses data (misalnya, menyimpan ke database)
      // Tampilkan dialog konfirmasi
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Data Mata Kuliah Tersimpan'),
          content: Text(
            'Kode: $_kodeMatkul\nNama: $_namaMatkul\nSKS: $_sksMatkul',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          // Kode Matkul Field
          TextFormField(
            decoration: const InputDecoration(
              labelText: 'Kode Mata Kuliah (Contoh: IF2210)',
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Kode Mata Kuliah tidak boleh kosong';
              }
              return null;
            },
            onSaved: (value) {
              _kodeMatkul = value!;
            },
          ),
          const SizedBox(height: 16),

          // Nama Matkul Field
          TextFormField(
            decoration: const InputDecoration(
              labelText:
                  'Nama Mata Kuliah (Contoh: Algoritma dan Struktur Data)',
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Nama Mata Kuliah tidak boleh kosong';
              }
              return null;
            },
            onSaved: (value) {
              _namaMatkul = value!;
            },
          ),
          const SizedBox(height: 16),

          // SKS Matkul Field
          TextFormField(
            decoration: const InputDecoration(
              labelText: 'SKS Mata Kuliah (Contoh: 3)',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'SKS tidak boleh kosong';
              }
              if (int.tryParse(value) == null) {
                return 'SKS harus berupa angka';
              }
              if (int.parse(value) < 1 || int.parse(value) > 6) {
                return 'SKS harus antara 1-6'; // Batasan SKS umum
              }
              return null;
            },
            onSaved: (value) {
              _sksMatkul = int.parse(value!);
            },
          ),
          const SizedBox(height: 24),

          // Submit Button
          ElevatedButton.icon(
            onPressed: _submitForm,
            icon: const Icon(Icons.save),
            label: const Text('Simpan Data Mata Kuliah'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ],
      ),
    );
  }
}
