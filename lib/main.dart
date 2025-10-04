import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  void _validateFields(BuildContext context) {
    final validSnackBar = SnackBar(
      content: Text(
        "Your fields are correct",
        style: TextStyle(fontSize: 16),
      ),
      backgroundColor: Colors.green,
      action: SnackBarAction(label: "OK", onPressed: () {}),
    );

    final invalidSnackBar = SnackBar(
      content: Text(
        "Your fields are not correct",
        style: TextStyle(fontSize: 16),
      ),
      backgroundColor: Colors.red,
      action: SnackBarAction(label: "Not valid", onPressed: () {}),
    );

    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(validSnackBar);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(invalidSnackBar);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green,
          title: Text('Forms'),
        ),
        body: Builder(builder: (context) {
          return Center(
            child: Card(
              elevation: 8,
              child: Container(
                height: 350,
                width: 300,
                padding: const EdgeInsets.all(8),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextFormField(
                        controller: _nameController,
                        decoration: InputDecoration(
                          hintText: 'Your Name',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter your name...";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 12),
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          hintText: 'Your Email',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null ||
                              !value.contains('@') ||
                              !value.contains('.')) {
                            return "Please enter a valid email...";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 12),
                      TextFormField(
                        controller: _passwordController,
                        obscureText: true,
                        decoration: InputDecoration(
                          hintText: 'Your Password',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.length < 6) {
                            return "Password must be at least 6 characters...";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 12),
                      InkWell(
                        onTap: () => _validateFields(context),
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Text(
                              "Submit",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
