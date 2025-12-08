import 'package:flutter/material.dart';
import 'package:mobile_app_development_it4/home_screen.dart';
import 'package:mobile_app_development_it4/login.dart';

class SignIn extends StatelessWidget {
  const SignIn({super.key});

  @override
  Widget build(BuildContext context) {
    final _formKey = GlobalKey<FormState>();
    String _name = '';
    String _email = '';
    final TextEditingController _passwordController = TextEditingController();

    double height;

    height = MediaQuery.of(context).size.height;
    void _submitForm() {
      if (_formKey.currentState!.validate()) {
        _formKey.currentState!.save();
        print(
          'Name: $_name, Email: $_email, Password : ${_passwordController.text}',
        );
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => HomeScreen()),
        );
      }
    }

    return Scaffold(
      backgroundColor: Color(0xFF219ebc),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 160,
              width: double.infinity,
              color: Color(0xFF219ebc),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(60.0),
                    child: Text(
                      " تسجيل الدخول",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 15),
            Container(
              height: height * 0.80,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Padding(
                // padding: const EdgeInsets.only(left: 15, right: 15, top: 20),
                padding: const EdgeInsets.all(20.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Text("اسم المستخدم", textAlign: TextAlign.end),
                        ],
                      ),
                      TextFormField(
                        decoration: InputDecoration(labelText: 'Name'),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your name';
                          }
                          return null;
                        },
                        onSaved: (value) {
                          _name = value!;
                        },
                      ),
                      // TextField(
                      //   decoration: InputDecoration(
                      //     focusedBorder: OutlineInputBorder(
                      //       borderRadius: BorderRadius.circular(30.0),
                      //       borderSide: BorderSide(color: Color(0xFF219ebc)),
                      //     ),
                      //     border: OutlineInputBorder(
                      //       borderRadius: BorderRadius.circular(30.0),
                      //     ),
                      //   ),
                      //   controller: _controller1,
                      // ),
                      SizedBox(height: 20),
                      Row(
                        children: [
                          Text("كلمة المرور", textAlign: TextAlign.end),
                        ],
                      ),
                      TextFormField(
                        controller: _passwordController,
                        decoration: InputDecoration(labelText: 'Password'),
                        obscureText: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          } else if (value!.length < 8) {
                            return ' password should be at least 8 chars';
                          } else if (!RegExp("[a-z]").hasMatch(value!)) {
                            return ' password should at least one lowercase chars';
                          } else if (!RegExp("[A-Z]").hasMatch(value!)) {
                            return ' password should at least one uppercase chars';
                          } else if (!RegExp(
                            "[!#\$%&'*+-/=?^_`{|}~@]",
                          ).hasMatch(value!)) {
                            return ' password should at least one symbol';
                          } else if (!RegExp("[0-9]").hasMatch(value!)) {
                            return ' password should at least one number';
                          }
                          return null;
                        },
                      ),
                      // TextField(
                      //   obscureText: true,
                      //   keyboardType: TextInputType.visiblePassword,
                      //   decoration: InputDecoration(
                      //     suffixIcon: Icon(Icons.visibility_off),

                      //     // focusColor: Color(0xFF219ebc),
                      //     // fillColor: Color(0xFF219ebc),
                      //     focusedBorder: OutlineInputBorder(
                      //       borderRadius: BorderRadius.circular(30.0),
                      //       borderSide: BorderSide(color: Color(0xFF219ebc)),
                      //     ),
                      //     border: OutlineInputBorder(
                      //       borderRadius: BorderRadius.circular(30.0),
                      //     ),
                      //   ),
                      //   controller: _controller2,
                      // ),
                      // SizedBox(height: 10),
                      Row(
                        children: [
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Login(),
                                ),
                              );
                            },
                            child: Text(
                              "هل نسيت كلمة المرور؟",
                              textAlign: TextAlign.end,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF219ebc),
                              ),
                            ),
                          ),
                        ],
                      ),
                      // ElevatedButton(onPressed: _submitForm, child: Text('Submit')),
                      // SizedBox(height: 10),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF219ebc),
                        ),
                        onPressed: _submitForm,
                        child: Text(
                          'تسجيل الدخول',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                      SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Container(
                            height: 2,
                            color: Color(0xFF219ebc),
                            width: 140,
                          ),
                          Text("or"),
                          Container(
                            height: 2,
                            color: Color(0xFF219ebc),
                            width: 140,
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF219ebc),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => HomeScreen(),
                            ),
                          );
                        },
                        child: Text(
                          ' تسجيل الدخول باستخدام جوجل',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Login()),
                          );
                        },
                        child: Text(
                          "لديك حساب؟  ",
                          textAlign: TextAlign.end,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF219ebc),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
