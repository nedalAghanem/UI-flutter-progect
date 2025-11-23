import 'package:flutter/material.dart';

import '../widgets/app_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late TextEditingController _emailTextController;
  late TextEditingController _passwordTextController;
  String? emailErrorTexet;
  String? passwordErrorText;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _emailTextController =
        TextEditingController(); // اذا اردنا وضع قيمة اولية توضع بالاقواس
    _passwordTextController = TextEditingController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _emailTextController.dispose();
    _passwordTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Login',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome Back... ',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
            Text(
              'Enter Email & Password ',
              style: TextStyle(color: Colors.grey, fontSize: 18),
            ),
            SizedBox(height: 20),
            appTextField(
              textEditingController: _emailTextController,
              hint: 'Email',
              prefixIcon: Icons.email,
              textInputType: TextInputType.emailAddress,
              textColor: Colors.green.shade300,
              errorText: emailErrorTexet,
            ),
            appTextField(
              textEditingController: _passwordTextController,
              hint: 'Password',
              prefixIcon: Icons.lock,
              textInputType: TextInputType.text,
              textColor: Colors.green.shade300,
              errorText: passwordErrorText,
              obscureText: true,
            ),
            SizedBox(height: 25),

            ElevatedButton(
              onPressed: () => performLogin(),
              child: Text('Login'),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // SOLID - #1 Single Responsibility
  void performLogin() {
    if (checkData()) {
      login();
    }
  }

  bool checkData() {
    if (_emailTextController.text.isNotEmpty &&
        _passwordTextController.text.isNotEmpty) {
      checkErrors();
      return true;
    }
    checkErrors();
    showMessage(message: 'Enter Required Fields! ', error: true);
    return false;
  }

  void checkErrors() {
    setState(() {
      emailErrorTexet = _emailTextController.text.isEmpty
          ? 'Enter Email'
          : null;
      passwordErrorText = _passwordTextController.text.isEmpty
          ? 'Enter Password'
          : null;
    });
  }

  void login() {
    showMessage(message: 'Logged in Successfully!');
    Future.delayed(Duration(seconds: 2), () {
      Navigator.pushReplacementNamed(context, '/main_screen');
    });
  }

  void showMessage({required String message, bool error = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: error ? Colors.red : Colors.greenAccent,
        duration: Duration(seconds: 2),
        // هذه الخاصية تعمل بروز للسناكبار ولا يمكن تغيير الابعاد الا تكون هذه مفعلة
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.only(bottom: 20, top: 20, left: 20, right: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        action: SnackBarAction(
          label: 'UNDO',
          onPressed: () {},
          textColor: Colors.orange,
        ),
        onVisible: ()=> print('Visible'),
        elevation: 8, // الظل
      ),
    );
  }
}
