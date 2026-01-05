import 'package:flutter/material.dart';
import 'package:taxiuuse/data/loginmodel.dart';
import 'package:taxiuuse/domain/service/loginservice.dart';

import 'package:taxiuuse/presentation/widegts/textfield.dart';


class loginScreen extends StatefulWidget {
  const loginScreen({super.key});

  @override
  State<loginScreen> createState() => _loginScreenState();
}

class _loginScreenState extends State<loginScreen> {
 
  final emailCtrl = TextEditingController();
 
  final passCtrl = TextEditingController();


  void register() async {
    

    Loginmodel login = Loginmodel(
      
      email: emailCtrl.text,
    
      password: passCtrl.text,
    );

    bool success = await loginApiService.loginUser(login);

    if (success) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Loggedin Successfully")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 50),
              const Text("Let’s get Started",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              const Center(
                child: Text("Register",
                    style: TextStyle(color: Colors.amber, fontSize: 18)),
              ),
              const SizedBox(height: 20),

        
             

              const SizedBox(height: 15),
              const Text("Email"),
              CustomInput(
                hint: "email",
                icon: Icons.email_outlined,
                controller: emailCtrl,
              ),

              const SizedBox(height: 15),
             
              CustomInput(
                hint: "password",
                icon: Icons.remove_red_eye_outlined,
                controller: passCtrl,
                isPassword: true,
              ),

           

              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: register,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text(" Login",style: TextStyle(color:Colors.white),),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
