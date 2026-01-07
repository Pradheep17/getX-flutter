
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getxflutter/contollers/home_controller.dart';

import '../home/home_page.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  MyController controllers= Get.put(MyController());
  bool _rememberMe = false;
  TextEditingController userName=TextEditingController();
  TextEditingController passWord=TextEditingController();

void checkValidUser(String name,String paswrd,bool checkbox){
  if((name.isEmpty||paswrd.isEmpty)){
    log(name.toString()+paswrd.toString()+checkbox.toString());
    Get.snackbar("Alert !!!", "Please check all fields are filled?",backgroundColor: Colors.black87,colorText: Colors.white);
  }
  else if(checkbox==false){
    Get.snackbar("Alert !!!", "Please fill Remember ME",backgroundColor: Colors.red[400],colorText: Colors.white);
  }
  else{
    if(name=="ItsME"&&paswrd=="123456"){Get.to(()=>const HomePage());}
    else {Get.snackbar("Alert !!!", "Does not match your Credentials",backgroundColor: Colors.red[400],colorText: Colors.white);}
  }

}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:const Text('Login Screen'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const FlutterLogo(size: 100.0),
                const SizedBox(height: 20.0),

                // Using a Card widget for login form
                Card(
                  elevation: 4.0,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                         TextField(
                          controller: userName,
                          decoration: const InputDecoration(
                            hintText: 'Username',
                            prefixIcon: Icon(Icons.person),
                          ),
                        ),
                        const SizedBox(height: 10.0),
                         TextField(
                          controller: passWord,
                          decoration: const InputDecoration(
                            hintText: 'Password',
                            prefixIcon: Icon(Icons.lock),
                          ),
                          obscureText: true,
                        ),
                        const SizedBox(height: 10.0),
                        Row(
                          children: [
                            Checkbox(
                              value: _rememberMe,
                              onChanged: (value) {
                                setState(() {
                                  _rememberMe = value!;
                                });
                              },
                            ),
                            const Text('Remember Me'),
                            const Spacer(),
                            InkWell(
                              onTap: () {
                                // Forgot password logic goes here
                              },
                              child: const Text(
                                'Forgot Password?',
                                style: TextStyle(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20.0),
                        ElevatedButton(
                          onPressed: () {
                            // Login logic goes here
                          checkValidUser(userName.text, passWord.text, _rememberMe);
                          },
                          child: const Text('Login'),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20.0),

                const Text('Or login with:'),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Using the SocialIcons widget for social media login options
                    SocialIcons(
                      iconData: Icons.facebook,
                      onPressed: () {
                        // Facebook login logic goes here
                      },
                    ),
                    SocialIcons(
                      iconData: Icons.g_mobiledata,
                      onPressed: () {
                        // Google login logic goes here
                      },
                    ),
                    SocialIcons(
                      iconData: Icons.wb_twilight_outlined,
                      onPressed: () {
                        // Twitter login logic goes here
                      },
                    ),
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

class SocialIcons extends StatelessWidget {
  final IconData iconData;
  final VoidCallback onPressed;

  SocialIcons({required this.iconData, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(iconData),
      onPressed: onPressed,
      iconSize: 36.0,
      color: Colors.blue,
    );
  }
}
