import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import 'login_screen.dart';

class RegisterScreen extends StatelessWidget {
  final email = TextEditingController();
  final pass = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);

    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).cardColor,
        elevation: 0,
        title: Text(
          "Register",
          style: TextStyle(
            color: Theme.of(context).textTheme.bodyLarge!.color,
            fontFamily: "Caveat",
            fontSize: 30,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // EMAIL FIELD
            TextField(
              controller: email,
              decoration: InputDecoration(
                labelText: "Email",
                labelStyle: TextStyle(
                  color: Theme.of(context).textTheme.bodyMedium!.color,
                  fontFamily: "Caveat",
                  fontSize: 22,
                ),
                filled: true,
                fillColor: Theme.of(context).scaffoldBackgroundColor,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
              ),
              style: TextStyle(
                color: Theme.of(context).textTheme.bodyLarge!.color,
                fontSize: 20,
              ),
            ),

            const SizedBox(height: 16),

            // PASSWORD FIELD
            TextField(
              controller: pass,
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Password",
                labelStyle: TextStyle(
                  color: Theme.of(context).textTheme.bodyMedium!.color,
                  fontFamily: "Caveat",
                  fontSize: 22,
                ),
                filled: true,
                fillColor: Theme.of(context).scaffoldBackgroundColor,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
              ),
              style: TextStyle(
                color: Theme.of(context).textTheme.bodyLarge!.color,
                fontSize: 20,
              ),
            ),

            const SizedBox(height: 20),

            // REGISTER BUTTON
            ElevatedButton(
              onPressed: () async {
                final emailText = email.text.trim();
                final passText = pass.text.trim();

                if (emailText.isEmpty || passText.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Email and password cannot be empty"),
                      backgroundColor: Colors.red.shade400,
                    ),
                  );
                  return;
                }

                if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}')
                    .hasMatch(emailText)) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Please enter a valid email"),
                      backgroundColor: Colors.red.shade400,
                    ),
                  );
                  return;
                }

                if (passText.length < 6) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Password must be at least 6 characters"),
                      backgroundColor: Colors.red.shade400,
                    ),
                  );
                  return;
                }

                final success = await auth.register(emailText, passText);
                if (success) {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => LoginScreen()),
                        (route) => false,
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Registration failed"),
                      backgroundColor: Colors.red.shade400,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF6A3EA1),
                padding: EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              child: Text(
                "Register",
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: "Caveat",
                  fontSize: 24,
                ),
              ),
            ),

            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                "Already have an account? Login",
                style: TextStyle(
                  color: Color(0xFF6A3EA1),
                  fontSize: 20,
                  fontFamily: "Caveat",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
