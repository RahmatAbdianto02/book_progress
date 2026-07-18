class Book {
  final String title;
  final String author;
  final int totalPages;

   const Book({required this.title, required this.author, required this.totalPages});
   @override
 String toString(){
  return 'Book(title: $title, author: $author, totalPages: $totalPages)';
 }
}
 