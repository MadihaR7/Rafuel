import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:rafuel/screens/home_screen.dart';
import 'package:rafuel/screens/signup_screen.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController uname = TextEditingController(); // email as username
  TextEditingController psd = TextEditingController();

  final DatabaseReference _database = FirebaseDatabase.instance.ref();

  // Function to check if user exists by email and password
  Future<bool> validateUser(String email, String password) async {
    try {
      // Search all users by checking the 'email' field
      DataSnapshot snapshot = await _database.child("users").get();

      if (snapshot.exists) {
        // Iterate through each user to find the email
        Map<dynamic, dynamic> users = snapshot.value as Map<dynamic, dynamic>;

        // Loop through users and find matching email
        for (var key in users.keys) {
          if (users[key]['email'] == email) {
            // If email matches, check if the password matches as well
            String storedPassword = users[key]['psd'];
            if (storedPassword == password) {
              return true;  // User validated successfully
            } else {
              return false;  // Incorrect password
            }
          }
        }
        return false;  // No matching email found
      } else {
        return false;  // Users data does not exist
      }
    } catch (e) {
      print("Error: $e");
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[600], // Yellow background shade
      body: Stack(
        children: [
          // Background wave shape
          Positioned(
            top: -1, // Position the wave shape at the top of the screen
            left: 0,
            right: 0,
            child: CustomPaint(
              size: Size(MediaQuery.of(context).size.width, 200),
              painter: WavePainter(),
            ),
          ),
          // Content area with text and buttons
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 50.0),
              child: Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 240),
                    Text(
                      'Welcome back!',
                      style: TextStyle(
                        fontSize: 45,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 40),
                    // Email TextField with updated style (used as username)
                    Container(
                      width: MediaQuery.of(context).size.width - 50, // Match TextField width
                      child: TextFormField(
                        controller: uname,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.email),
                          labelText: 'Email', // This is used as the username
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    // Password TextField with updated style
                    Container(
                      width: MediaQuery.of(context).size.width - 50, // Match TextField width
                      child: TextFormField(
                        controller: psd,
                        obscureText: true,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          prefixIcon: Icon(Icons.lock),
                          suffixIcon: Icon(Icons.remove_red_eye_outlined),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 18),
                    // Sign In Button (wrapped in a container to match TextField width)
                    Container(
                      width: MediaQuery.of(context).size.width - 50, // Match TextField width
                      child: ElevatedButton(
                        onPressed: () async {
                          bool userValidated = await validateUser(uname.text, psd.text);
                          if (userValidated) {
                            // If the user is valid, navigate to HomePage
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => HomePage(userName: '',)),
                            );
                          } else {
                            // Show an error message if login fails
                            showDialog(
                              context: context,
                              builder: (BuildContext context) => AlertDialog(
                                title: Text("Login Failed"),
                                content: Text("Invalid email or password."),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                    },
                                    child: Text("OK"),
                                  ),
                                ],
                              ),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white, // Button color
                          padding: EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          'Sign In',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    // Sign Up Button
                    Align(
                      alignment: Alignment.center,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Don't have an account?",
                            style: TextStyle(fontSize: 16, color: Colors.white),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => SignUpScreen()),
                              );
                            },
                            child: Text(
                              'Sign Up',
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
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

// Custom wave shape painter
class WavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    Path path = Path();
    path.lineTo(0, 0);
    path.lineTo(0, size.height - 50);
    path.quadraticBezierTo(
        size.width / 4, size.height,
        size.width / 2, size.height - 30
    );
    path.quadraticBezierTo(
        3 * size.width / 4, size.height - 60,
        size.width, size.height - 40
    );
    path.lineTo(size.width, 0);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}