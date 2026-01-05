import 'package:flutter/material.dart';
import 'package:taxiuuse/data/registermodel.dart';
import 'package:taxiuuse/domain/service/registerservice.dart';
import 'package:taxiuuse/presentation/screen/login.dart';
import 'package:taxiuuse/presentation/widegts/textfield.dart';


class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final passCtrl = TextEditingController();


  void register() async {
    

    UserModel user = UserModel(
      name: nameCtrl.text,
      email: emailCtrl.text,
      phone: phoneCtrl.text,
      password: passCtrl.text,
    );

    bool success = await ApiService.registerUser(user);

    if (success) {

      Navigator.push(context, MaterialPageRoute(builder: (context)=>loginScreen()));
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Registered Successfully")));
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

              const Text("User name"),
              CustomInput(
                hint: "user name",
                icon: Icons.person_outline,
                controller: nameCtrl,
              ),

              const SizedBox(height: 15),
              const Text("Email"),
              CustomInput(
                hint: "email",
                icon: Icons.email_outlined,
                controller: emailCtrl,
              ),

              const SizedBox(height: 15),
              const Text("Phone number"),
              CustomInput(
                hint: "Phone number",
                icon: Icons.phone,
                controller: phoneCtrl,
              ),

              const SizedBox(height: 15),
              const Text("Create password"),
              CustomInput(
                hint: "Create password",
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
                  child: const Text("Register",style: TextStyle(color:Colors.white),),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
