import 'package:book_progress/core/theme/app_spacing.dart';
import 'package:book_progress/core/theme/app_text_styles.dart';
import 'package:book_progress/features/books/add_book_page.dart';
import 'package:flutter/material.dart';

class BooksPage extends StatelessWidget {
  const BooksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold( 
      body:  Center(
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
      ),
    floatingActionButton: FloatingActionButton(
      onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context) => AddBookPage()));
      },
      child: const Icon(Icons.add) ,
      ),
    );
  }
}