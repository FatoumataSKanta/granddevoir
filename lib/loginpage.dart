import 'package:flutter/material.dart';
import 'package:granddevoir/booksliste.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  final loginController = TextEditingController();
  final passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("welcome to login page"),
            TextField(
              controller: loginController,
              decoration: InputDecoration(
                label: Text("login"),
                hintText: "entrez votre nom"
              ),

            ),
            SizedBox(height: 10,),
            TextField(
              controller: passwordController,
              decoration: InputDecoration(
                label: Text("Password"),
                hintText: "entrez votre mot de passe"
              ),

            ),
            SizedBox(height: 10,),
            ElevatedButton(onPressed: (){
              if(loginController.text == "3ii" && passwordController.text == "Passer@3ii2025"){

                Navigator.of(context).push(
               MaterialPageRoute<void>(
             builder: (context) => Booksliste(),
               ),
              );
              }else{
                ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text("login ou mot de passe incorrect")));
              }
            }, child: Text("connexion"))
            
          ],
        ),
      );
    
  }
}