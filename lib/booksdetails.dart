import 'package:flutter/material.dart';
import 'package:granddevoir/books.dart';

class Booksdetails extends StatelessWidget {
  const Booksdetails({super.key, required this.books});
  final Books books ;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(books.titre),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(books.urLUrl),
            SizedBox(height: 20,),
            Text("Titre: ${books.titre}", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
            SizedBox(height: 10,),
            Text("Auteur: ${books.auteur}", style: TextStyle(fontSize: 18),),
            SizedBox(height: 10,),
            Text("ID: ${books.id}", style: TextStyle(fontSize: 16),),
            SizedBox(height: 15,),
            Text("Description: Ceci est une description du livre ${books.titre}. C'est un ouvrage fascinant écrit par ${books.auteur} qui mérite d'être lu par tous les amateurs de littérature.", style: TextStyle(fontSize: 16),),
          ],
        
        ),
      ),

    );
  }
}