import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class Book {
  String name;
  String engName;
  String image;
  String description;
  double rating;
  int likes;
  int dislikes;
  int pages;

  Book({
    required this.name,
    required this.engName,
    required this.image,
    required this.description,
    required this.rating,
    required this.likes,
    required this.dislikes,
    required this.pages,
  });
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BooksPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class BooksPage extends StatelessWidget {
  List<Book> books = [
    Book(
      name: "Гарри Поттер",
      engName: "Harry Potter",
      image: "https://cdn.waterstones.com/bookjackets/large/9781/4088/9781408855652.jpg",
      description: "История мальчика-волшебника и его друзей.",
      rating: 4.9,
      likes: 1200,
      dislikes: 40,
      pages: 450,
    ),
    Book(
      name: "Властелин колец",
      engName: "Lord of the Rings",
      image: "https://images.booksense.com/images/027/129/9780618129027.jpg",
      description: "Эпическое путешествие ради спасения мира.",
      rating: 4.8,
      likes: 1100,
      dislikes: 30,
      pages: 600,
    ),
    Book(
      name: "1984",
      engName: "Nineteen Eighty-Four",
      image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ0BIkI0XGeXq9V5YMPBi57szqXD8TdUvLu4A&s",
      description: "Антиутопия про мир тотального контроля.",
      rating: 4.7,
      likes: 950,
      dislikes: 50,
      pages: 320,
    ),
    Book(
      name: "Мастер и Маргарита",
      engName: "Master and Margarita",
      image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRwxg9nmRcYWkj_03P2SAIllHSnuNXNlFFNVA&s",
      description: "Мистика, любовь и философия в Москве.",
      rating: 4.9,
      likes: 1300,
      dislikes: 20,
      pages: 480,
    ),
    Book(
      name: "Алхимик",
      engName: "The Alchemist",
      image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRiOFx4uyYaLnee64xjpmp63tqrcNslf4nURA&s",
      description: "История о поиске своего пути.",
      rating: 4.5,
      likes: 800,
      dislikes: 70,
      pages: 210,
    ),
    Book(
      name: "Шерлок Холмс",
      engName: "Sherlock Holmes",
      image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRQUGDPJ0dgwhYIivY0fZmdDbCFMXntR2TAnw&s",
      description: "Детектив расследует сложные дела.",
      rating: 4.6,
      likes: 900,
      dislikes: 60,
      pages: 350,
    ),
    Book(
      name: "Дюна",
      engName: "Dune",
      image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQWq4CzUJVabvL91N4jBYw_clF5f-QpmWNSZw&s",
      description: "Научная фантастика о борьбе за планету.",
      rating: 4.7,
      likes: 1000,
      dislikes: 55,
      pages: 520,
    ),
    Book(
      name: "Код да Винчи",
      engName: "Da Vinci Code",
      image: "https://s4-goods.ozstatic.by/replace_1000/456x360/66/266/10/10266066_0.jpg",
      description: "Тайны искусства и древние загадки.",
      rating: 4.4,
      likes: 760,
      dislikes: 80,
      pages: 400,
    ),
    Book(
      name: "Игры престолов",
      engName: "Game of Thrones",
      image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQI8R9XE6v48JFFDVSEB0bpXu26CIDL_ahZ1Q&s",
      description: "Борьба королевств за Железный трон.",
      rating: 4.8,
      likes: 1400,
      dislikes: 45,
      pages: 700,
    ),
    Book(
      name: "Маленький принц",
      engName: "Little Prince",
      image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQpuNT3KgTeEilCsIRBwh5EkxiyR0lI5w2vnQ&s",
      description: "Философская сказка о жизни и дружбе.",
      rating: 4.9,
      likes: 1500,
      dislikes: 10,
      pages: 120,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Список книг")),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          Book b = books[index];

          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailPage(book: b),
                ),
              );
            },
            child: Container(
              margin: EdgeInsets.all(10),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                border: Border.all(),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Image.network(b.image, width: 80, height: 100),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(b.name,
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold)),
                        SizedBox(height: 5),
                        Text("Рейтинг: ${b.rating}"),
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final Book book;

  DetailPage({required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(book.name)),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.network(book.image, height: 250),
              ),
              SizedBox(height: 15),
              Text(book.name,
                  style: TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold)),
              Text(book.engName, style: TextStyle(fontSize: 18)),
              SizedBox(height: 15),
              Text(book.description),
              SizedBox(height: 15),
              Text("Оценка: ${book.rating}"),
              Text("Страниц: ${book.pages}"),
              SizedBox(height: 10),
              Row(
                children: [
                  Icon(Icons.thumb_up),
                  SizedBox(width: 5),
                  Text("${book.likes}"),
                  SizedBox(width: 20),
                  Icon(Icons.thumb_down),
                  SizedBox(width: 5),
                  Text("${book.dislikes}"),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
