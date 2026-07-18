import 'package:book_progress/core/theme/app_spacing.dart';
import 'package:book_progress/core/theme/app_text_styles.dart';
import 'package:book_progress/features/books/add_book_page.dart';
import 'package:book_progress/features/books/models/book.dart';
import 'package:flutter/material.dart';

class BooksPage extends StatefulWidget {
  const BooksPage({super.key});

  @override
  State<BooksPage> createState() => _BooksPageState();
}

class _BooksPageState extends State<BooksPage> {
  // tempat penyimpanan sementara
  final List<Book> _books = [];
  @override
  Widget build(BuildContext context) {
    return  Scaffold( 
      body: _books.isEmpty ?
       Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.menu_book_outlined,
              size: 72,
            ),
            SizedBox(height: AppSpacing.md),
            Text('Belum ada buku', style: AppTextStyles.heading,
            ),
            SizedBox(height: AppSpacing.sm),
            Text(
              'Tekan tombol + untuk menambahkan buku pertama', style: AppTextStyles.bodySmall,
            )
          ],
        )
      ) : ListView.builder(
        itemCount: _books.length,
        itemBuilder: (context, index){
          final book = _books[index];
          return ListTile(
            title: Text(book.title),
            subtitle: Text(book.author),
            trailing: Text('${book.totalPages} hlm'),
          );
        }
        ),
    floatingActionButton: FloatingActionButton(
      onPressed: () async{
        final book = await Navigator.push<Book>(

          context,MaterialPageRoute(builder: (_) => AddBookPage())
          
        );
        if(book != null){
          setState(() {
            _books.add(book);
          });
        }
       
      },
      child: const Icon(Icons.add) ,
      ),
    );
  }
}