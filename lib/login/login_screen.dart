import 'package:flutter/material.dart';
import 'package:grocery/intro_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void login() {
    if (emailController.text.trim() == "nayeem@gmail.com" &&
        passwordController.text.trim() == "123456") {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const IntroPage()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Email or Password is incorrect")),
      );
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mediaSize = MediaQuery.of(context).size;

    return Scaffold(
      body: Column(
       
        children: [
          // Full background image
          // SizedBox(
          //   width: mediaSize.width,
          //   height: mediaSize.height,
          //   child: Image.asset(
          //     "lib/images/login.jpg",
          //     fit: BoxFit.cover,
          //   ),
          // ),

          // Dark overlay for readability
        //  Container(
        //     width: mediaSize.width,
        //     height: mediaSize.height,
        //     color: Colors.black.withOpacity(0.3),
        //   ),

          // Login Form
          SizedBox(
            height: 500,
            width: double.infinity,
            child: Card(
              color: Colors.white.withOpacity(0.85),
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  
                  mainAxisSize: MainAxisSize.min,
                  children: [
                const Text(
            "Welcome",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
                        ),
                        const SizedBox(height: 5),
                        const Text(
            "Please login to continue",
            style: TextStyle(fontSize: 16, color: Colors.black54),
                        ),
                        const SizedBox(height: 20),
                    
                  
                    const SizedBox(height: 20),
            
                    /// Email
                    TextField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        labelText: "Email",
                        prefixIcon: const Icon(Icons.email),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
            
                    /// Password
                    TextField(
                      controller: passwordController,
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: "Password",
                        prefixIcon: const Icon(Icons.lock),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
            
                    /// Forgot Password
                    TextButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text("Forgot Password"),
                            content:
                                const Text("Your password is: 123456"),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text("OK"),
                              ),
                            ],
                          ),
                        );
                      },
                      child: const Text(
                        "Forgot Password?",
                        style: TextStyle(color: Colors.blue),
                      ),
                    ),
            
                    const SizedBox(height: 20),
            
                    /// Login Button
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: login,
                        child: const Text("Login"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
