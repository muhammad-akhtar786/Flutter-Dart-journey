class Book {
  String title;
  String author;
  int pages;

  Book(this.title, this.author, this.pages);

  void showBook() {
    print("Title: $title, Author: $author, Pages: $pages");
  }
}

class Library {
  List<Book> books = [];

  void addBook(Book book) {
    books.add(book);
    print("Added '${book.title}' to the library");
  }

  void removeBook(String title) {
    books.removeWhere((b) => b.title == title);
    print("Removed '$title' from the library");
  }

  void showAllBooks() {
    if (books.isEmpty) {
      print("Library is empty.");
    } else {
      print("Books in Library:");
      for (var b in books) {
        b.showBook();
      }
    }
  }
}

void main() {
  Library myLibrary = Library();

  Book book1 = Book("2006", "Akhtar", 328);
  Book book2 = Book("The Alchemist", "Shahid", 208);

  myLibrary.addBook(book1);
  myLibrary.addBook(book2);

  myLibrary.showAllBooks();

  myLibrary.removeBook("2006");

  myLibrary.showAllBooks();
}
