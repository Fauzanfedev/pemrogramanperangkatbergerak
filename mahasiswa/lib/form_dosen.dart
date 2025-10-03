import 'package:flutter/material.dart';

class FormDosenPage extends StatelessWidget {
  const FormDosenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Dosen')),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: DosenForm(),
      ),
    );
  }
}

class DosenForm extends StatefulWidget {
  const DosenForm({super.key});

  @override
  State<DosenForm> createState() => _DosenFormState();
}

class _DosenFormState extends State<DosenForm> {
  final _formKey = GlobalKey<FormState>();
  String _nidn = '';
  String _nama = '';
  String _homeBase = '';
  String _email = '';
  String _noTlp = '';

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      // Logic to process the data (e.g., save to a database or list)
      // For now, let's just show a confirmation dialog
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Data Dosen Tersimpan'),
          content: Text(
            'NIDN: $_nidn\nNama: $_nama\nHome Base: $_homeBase\nEmail: $_email\nNo. Tlp: $_noTlp',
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
          // NIDN Field
          TextFormField(
            decoration: const InputDecoration(
              labelText: 'NIDN',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'NIDN tidak boleh kosong';
              }
              return null;
            },
            onSaved: (value) {
              _nidn = value!;
            },
          ),
          const SizedBox(height: 16),

          // Nama Field
          TextFormField(
            decoration: const InputDecoration(
              labelText: 'Nama',
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Nama tidak boleh kosong';
              }
              return null;
            },
            onSaved: (value) {
              _nama = value!;
            },
          ),
          const SizedBox(height: 16),

          // Home Base Field
          TextFormField(
            decoration: const InputDecoration(
              labelText: 'Home Base',
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Home Base tidak boleh kosong';
              }
              return null;
            },
            onSaved: (value) {
              _homeBase = value!;
            },
          ),
          const SizedBox(height: 16),

          // Email Field
          TextFormField(
            decoration: const InputDecoration(
              labelText: 'Email',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.emailAddress,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Email tidak boleh kosong';
              }
              if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                return 'Masukkan email yang valid';
              }
              return null;
            },
            onSaved: (value) {
              _email = value!;
            },
          ),
          const SizedBox(height: 16),

          // No Tlp Field
          TextFormField(
            decoration: const InputDecoration(
              labelText: 'No. Tlp',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.phone,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Nomor telepon tidak boleh kosong';
              }
              return null;
            },
            onSaved: (value) {
              _noTlp = value!;
            },
          ),
          const SizedBox(height: 24),

          // Submit Button
          ElevatedButton.icon(
            onPressed: _submitForm,
            icon: const Icon(Icons.save),
            label: const Text('Simpan Data'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ],
      ),
    );
  }
}
