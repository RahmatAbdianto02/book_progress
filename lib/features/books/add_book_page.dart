import 'package:flutter/material.dart';

class AddBookPage extends StatefulWidget {
  const AddBookPage({super.key});

  @override
  State<AddBookPage> createState() => _AddBookPageState();
}

class _AddBookPageState extends State<AddBookPage> {
  final _titleController = TextEditingController();
  final _authController = TextEditingController();
  final _pagesController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Buku'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: 'Nama Buku'
              ),
            ),
            SizedBox(height: 16,),
            TextField(
              controller: _authController,
              decoration: InputDecoration(
                labelText: 'Penulis',
              ),
            ),
            SizedBox(height: 16,),
            TextField(
              controller: _pagesController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Jumlah Halaman',
              ),
            )
          ],
        ),
        )

    );
  }
}