import 'package:book_progress/features/books/models/book.dart';
import 'package:flutter/material.dart';

class AddBookPage extends StatefulWidget {
  const AddBookPage({super.key});

  @override
  State<AddBookPage> createState() => _AddBookPageState();
}

class _AddBookPageState extends State<AddBookPage> {
  final _formKey = GlobalKey<FormState>();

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
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: 'Nama Buku'
                ),
                 validator: (value){
                  if (value == null || value.trim().isEmpty){
                    return 'Nama buku wajib diisi';
                  }
                },
              ),
              SizedBox(height: 16,),
              TextFormField(
                controller: _authController,
                decoration: InputDecoration(
                  labelText: 'Penulis',
                ),
                validator: (value){
                  if (value == null || value.trim().isEmpty){
                    return 'Penulis wajib diisi';
                  }
                },
              ),
              SizedBox(height: 16,),
              TextFormField(
                controller: _pagesController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Jumlah Halaman',
                ),
                validator: (value) {
                if (value == null || value.trim().isEmpty) {
                return 'Jumlah halaman wajib diisi';
               }
                     return null;
},
              ),
              
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: (){
                    if (_formKey.currentState!.validate()){
                      final title = _titleController.text.trim();
                      final author = _authController.text.trim();
                      final pages = int.parse(_pagesController.text.trim());
                      final book = Book(
                        title: title, 
                        author: author, 
                        totalPages: pages
                        );
                      Navigator.pop(context, book);
                      
                    }

                  }, 
                  child: Text('Simpan')),
                  
              )
            ],
          ),
        ),
        )

    );
  }
  void dispose(){
    _titleController.dispose();
    _authController.dispose();
    _pagesController.dispose();
    super.dispose();
  }
}