import 'package:e_grocery_store/Screens/splash/auth/login_screen.dart';
import 'package:flutter/material.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});
  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool remember_me = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: const Text("Talkiee", style: TextStyle(),),
      //   backgroundColor: Color(0xFFCDE0C9),
      //   foregroundColor: Colors.green,
      //   elevation: 5,
      // ),

      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFFFF8E1), Color(0xFFFFF3CD)])),
        child: Center(
          child: Container(
            width: 300,
            height: 550,
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Colors.yellow.shade50,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Column(
              children: [
                Container(
                  height: 100,
                  width: 100,
                  decoration: const BoxDecoration(
                    color: Color.fromARGB(255, 228, 230, 215),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.camera_alt_outlined,
                    color: Color.fromARGB(255, 222, 160, 181),
                    size: 45,
                  ),
                ),
                const SizedBox(
                  height: 30,
                ),
                TextField(
                  decoration: InputDecoration(
                      hintText: "Choose Username...",
                      prefixIcon: const Icon(Icons.person),
                      filled: true,
                      fillColor: Color.fromARGB(255, 228, 230, 215),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(40),
                        borderSide: BorderSide.none,
                      )),
                ),
                const SizedBox(height: 10),
                TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: "Enter Password...",
                    prefixIcon: const Icon(Icons.password),
                    filled: true,
                    fillColor: Color.fromARGB(255, 228, 230, 215),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(40),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 10),
                TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: "Re enter Password...",
                    prefixIcon: const Icon(Icons.password),
                    filled: true,
                    fillColor: Color.fromARGB(255, 228, 230, 215),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(40),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 10),
                TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: "Enter Phone number...",
                    prefixIcon: const Icon(Icons.contact_phone_rounded),
                    filled: true,
                    fillColor: Color.fromARGB(255, 228, 230, 215),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(40),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),


                const SizedBox(height: 5),
               
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFE9FFDB),
                          shape: const StadiumBorder(),
                        ),
                        child: const Text("Create Account")),
                  ],
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    OutlinedButton(onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginScreen(),
                        ),
                      );
                    }, child: Text("Login ?")),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
