import 'package:e_grocery_store/Screens/splash/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'sign_up_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool remember_me = true;
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
            height: 470,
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
                      hintText: "Username",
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
                  obscureText: _obscurePassword,
                  decoration: InputDecoration(
                    hintText: "Password",
                    prefixIcon: const Icon(Icons.password),
                    suffixIcon: IconButton(onPressed: (){
                      setState(() {
                        _obscurePassword=!_obscurePassword;
                      });
                    },
                        icon: Icon(
                          _obscurePassword? Icons.visibility_off: Icons.visibility
                        )
                    ),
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
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Checkbox(
                            value: remember_me,
                            onChanged: (value) {
                              setState(() {
                                remember_me = value!;
                              });
                            })
                      ],
                    ),
                    const Text("Remember me"),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const HomeScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFE9FFDB),
                          shape: const StadiumBorder(),
                        ),
                        child: const Text("Login")),
                    ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SignUpScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFE9FFDB),
                          shape: const StadiumBorder(),
                        ),
                        child: const Text("Sign up?"))
                  ],
                ),
                TextButton(
                    onPressed: () {}, child: const Text("Forget password ?")),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
