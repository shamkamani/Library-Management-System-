/*void main() {
  //type anotation
  String name = "sham";
  name = "kamani";
  print(name);
  int age = 22;
  age = 23;
  print(age);
  bool isOpen = true;
  isOpen = false;
  print(isOpen);
  double averageRating = 7;
  averageRating = 6;
  print(averageRating);
  int? point;
  print(point);
}*/
// functions
/*greet(name, age) {
  return (name, age);
}

void main() {
  final greet = ("sham", 21);
  print(greet);
}*/
/*result( String grade) {
  return (grade);
}

void main() {
  final result = ("pass");
  print("your result is $result");
}*/
/*void main() {
  List<dynamic> score = [22, 34, 10, 45, "sham"];
  print(score);
  score.add(20);
  print(score);
  print(score.length);
  print(score.indexOf(34));
}*/
/*void main() {
  List<int> num = [56, 46, 100, 135];
  for (int num in num) {
    if (num > 50) {
      print("the num is $num");
    } else {
      print("nope");
    }
  }
}*/
/*class info {
  String name = "sham";
  int age = 22;
  String department = "22bscs";
  String getDetails() {
    return "Name: $name, Age: $age, Department: $department";
  }
}

class work {
  String job = "student";
  String university = "MUET";
  String city = "HYD";
  String getDetails() {
    return "job: $job, university: $university, city: $city";
  }
}

class skill {
  String language = "Pyton";
  String grades = "pass";
  String getDetails() {
    return "language: $language, grade: $grades";
  }
}

void main() {
  info myinfo = new info();
  print(myinfo.getDetails());
  work mywork = new work();
  print(mywork.getDetails());
  skill myskill = new skill();
  print(myskill.getDetails());
}*/

class Book {
  String title;
  String Author;
  String isbn;
  bool isavailable;

  Book(this.title, this.Author, this.isbn, this.isavailable);
}

class Library {
  List<Book> books = [];
  List<Loan> loans = [];

  void loansBook(Book book, Member member) {
    if (book.isavailable) {
      book.isavailable = false;
      loans.add(Loan(book, member, DateTime.now()));
    } else {
      print('${book.title}is not availble');
    }
  }

  void addBook(Book book) {
    books.add(book);
  }

  void listBook() {
    print('----List All Books In Library---');
    for (var book in books) {
      print(
        'Title:${book.title},Author:${book.Author},ISBN:${book.isbn},Available:${book.isavailable}',
      );
    }
  }

  void listloanBook() {
    print('----List All Books In Library---');
    for (var loan in loans) {
      print(
        'Title:${loan.book.title},Author:${loan.book.Author},ISBN:${loan.book.isbn},Available:${loan.book.isavailable}',
      );
    }
  }
}

class Member {
  String name;
  String memberId;

  Member(this.name, this.memberId);
}

class Loan {
  Book book;
  Member member;
  DateTime loanDate;
  DateTime? returnDate;

  Loan(this.book, this.member, this.loanDate, {this.returnDate});

  void returnBook() {
    returnDate = DateTime.now();
    book.isavailable = true;
  }
}

void main() {
  Book book1 = Book('1984', 'Georage Orwell', '123456789', true);
  Book book2 = Book(
    'Harry Potter and the Philosopher Stone',
    'J.K. Rowling',
    '987654321',
    true,
  );
  Book book3 = Book(
    'The Great Gatsby',
    'F. Scott Fitzgerald',
    '9780743273565',
    true,
  );
  Book book4 = Book(
    'Pride and Prejudice',
    'Jane Austen',
    '9780141439518',
    true,
  );
  Book book5 = Book(
    'The Catcher in the Rye',
    'J.D. Salinger',
    '9780316769488',
    true,
  );
  Book book6 = Book(
    'Harry Potter and the Philosopher\'s Stone',
    'J.K. Rowling',
    '9780747532699',
    true,
  );
  Book book7 = Book('The Hobbit', 'J.R.R. Tolkien', '9780547928227', true);
  Book book8 = Book('Brave New World', 'Aldous Huxley', '9780060850524', true);
  Book book9 = Book('Fahrenheit 451', 'Ray Bradbury', '9781451673319', true);
  Book book10 = Book('The Alchemist', 'Paulo Coelho', '9780061122415', true);

  Library library = Library();
  library.addBook(book1);
  library.addBook(book2);
  library.addBook(book3);
  library.addBook(book4);
  library.addBook(book5);
  library.addBook(book6);
  library.addBook(book7);
  library.addBook(book8);
  library.addBook(book9);
  library.addBook(book10);
  library.listBook();

  Member member1 = Member('Jack dawn', 'M001');
  Member member2 = Member('Roman Clay', 'B011');
  Member member3 = Member('Brock liester', 'B1202');
  Member member4 = Member('Sami Hugh', 'A8920');

  library.loansBook(book1, member1);
  library.loansBook(book3, member4);
  library.loansBook(book7, member2);
  library.loansBook(book5, member3);

  library.listloanBook();
}
