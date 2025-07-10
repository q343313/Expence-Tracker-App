


import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';

class Firebaseauthentications {

  signup(String email,String password)async{
    try{

      UserCredential credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(email: email, password: password);

    }on FirebaseAuthException catch(e){
      if(e.code == "email-already-in-use"){
        return "email-already-in-use";
      }else{
        throw Exception("Something Wrong!! ${e.message.toString()}");
      }
    }
  }

  login(String email,String password)async{
    try {

      await FirebaseAuth.instance.signInWithEmailAndPassword(email: email, password: password);
      return "User Login Succesfully";

    }on FirebaseAuthException catch(e){

      throw Exception("Error Occure ${e.message.toString()}");
    }
  }

  resetpassword(String email)async{
    try{
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      return "Email Send Reset Password";

    }on FirebaseAuthException catch(e){
      throw Exception("Error Occure ${e.message.toString()}");
    }
  }

  logout()async{
    try{

      await FirebaseAuth.instance.signOut();

    }on FirebaseAuthException catch(e){
      throw Exception("Error Occure ! ${e.message.toString()}");
    }
  }

}