import 'package:flutter/material.dart';
import 'package:granddevoir/books.dart';
import 'package:granddevoir/booksdetails.dart';

class Booksliste extends StatefulWidget {
  const Booksliste({super.key});

  @override
  State<Booksliste> createState() => _BookslisteState();
}

class _BookslisteState extends State<Booksliste> {
  List<Books> books = [
    Books("01", "le petit prince", "Antoine de Saint-Exupéry", "https://th.bing.com/th/id/OIP.jUFw8IfTKeNANu4iNRt1agHaKo?w=140&h=201&c=7&r=0&o=5&cb=ucfimg2&dpr=1.3&pid=1.7&ucfimg=1"),
    Books("02", "le petit chaperon rouge", "Charles Perrault", "https://th.bing.com/th/id/OIP.g_QCLzp9gs716jeE7en09QHaHa?w=172&h=180&c=7&r=0&o=5&cb=ucfimg2&dpr=1.3&pid=1.7&ucfimg=1"),
    Books("03", "le seigneur des anneaux", "J.R.R. Tolkien", "https://th.bing.com/th/id/OIP.B8Y_4kRlvO8DKXXTZFhX7QHaMP?w=194&h=321&c=7&r=0&o=5&cb=ucfimg2&dpr=1.3&pid=1.7&ucfimg=1"),
    Books("04", "Roméo et Juliette", "William Shakespeare", "https://th.bing.com/th/id/OIP.5s9HNR7UhrxTSxxztDkohAAAAA?w=196&h=318&c=7&r=0&o=5&cb=ucfimg2&dpr=1.3&pid=1.7&ucfimg=1"),
    Books("05", "Arthur et les chevaliers de la table ronde", "Maurice Druon", "https://th.bing.com/th/id/OIP.7Mnn0aAdgwGB6f7r72dFlwHaKh?w=208&h=296&c=7&r=0&o=5&cb=ucfimg2&dpr=1.3&pid=1.7&ucfimg=1"),
    Books("06", "Le tour du monde en 80 jours", "Jules Verne", "https://th.bing.com/th/id/OIP.oXu8FeVG4N0KnOT4ACzJXwHaLH?w=204&h=306&c=7&r=0&o=5&cb=ucfimg2&dpr=1.3&pid=1.7&ucfimg=1"),
    Books("07", "Le monde de Narnia", "C.S. Lewis", "https://th.bing.com/th/id/OIP.icuZw-nC5ESid8nLulUi7wAAAA?w=197&h=315&c=7&r=0&o=5&cb=ucfimg2&dpr=1.3&pid=1.7&ucfimg=1")
  ];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Liste des livres"),
      ),
      body: ListView.builder(
        itemCount: books.length,
        
        itemBuilder: (context, index) {
          return InkWell(
            onTap: (){
               Navigator.of(context).push(
               MaterialPageRoute<void>(
             builder: (context) => Booksdetails(books: books[index]),
               ),
              );
            },
            child: Card(
              elevation: 0.4,
              child: ListTile(
                leading: Image.network(books[index].urLUrl),
                title: Text(books[index].titre),
                subtitle: Text(books[index].auteur),
              ),
            ),
          );
        },
      ),
    );
  }
}