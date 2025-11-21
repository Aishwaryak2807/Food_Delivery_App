import 'package:flutter/material.dart';
import 'package:fooddelivery/Common/colors.dart';
import 'package:fooddelivery/Common/constants.dart';
import 'package:fooddelivery/Screen/home_screen.dart';

class loginScreen extends StatefulWidget {
  const loginScreen({super.key});

  @override
  State<loginScreen> createState() => _loginScreenState();
}

class _loginScreenState extends State<loginScreen> {
 
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  String _email = '';
  String _password = ''; // underscore defines local variable



  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 243, 218, 240),
      resizeToAvoidBottomInset:
          true, // Allows screen to adjust when keyboard appears

      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: SingleChildScrollView(
          // gives scrollable view
          child: Form(
            key: formKey,

            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  // widgets can be overlapped one above the other
                  children: [
                    Image.asset(
                     bgimg,
                      height: height * 0.40,
                      width: width,
                      fit: BoxFit.cover,
                    ),
                    Container(
                      height: height * 0.47,
                      width: width,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          stops: [0.4, 0.8],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            const Color.fromARGB(255, 243, 218, 240),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      // to move the overlapping widget
                      bottom: 10,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: const Color.fromARGB(255, 160, 52, 135),
                              height: 1.4,
                            ),
                            text: "$appName\n",
                            children: [
                              TextSpan(
                                text: slogan,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: const Color.fromARGB(255, 41, 67, 158),
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Column
                        // ( children: [
                        //   Text(appName,style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold ),),
                        //   Text(slogan,style:TextStyle(fontSize:16,color:Colors.blueGrey)),
                        //   ],
                        //   )
                      ),
                    ),
                  ],
                ),

                //Center(child: Text(appName,style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold ),)),
                //Center(child: Text(slogan,style:TextStyle(fontSize:16,color:Colors.blueGrey))),
                Padding(
                  padding: const EdgeInsets.all(
                    8.0,
                  ), //only(left:8.0)
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          bgColor,
                          const Color.fromARGB(255, 243, 218, 240),
                        ],
                      ),
                      border: Border(
                        left: BorderSide(
                          color: const Color.fromARGB(255, 178, 103, 177),
                          width: 5,
                        ),
                      ),
                    ),
                    child: Text(
                      " $login ",
                      style: TextStyle(
                        color: Color.fromARGB(255, 178, 103, 177),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(
                    10.0,
                  ), //symmetric(horizontal:10.0),//only(left:10.0,right:10.0),
                  child: TextFormField(
                    onSaved: (value) {
                      _email = value ?? ''; // if null uses empty string
                    },

                    validator: (email) {
                      if (email == null || email.isEmpty) //(email!.isEmpty)
                      {
                        return "Please Enter Email";
                      } else if (!emailRegExp.hasMatch(email)) {
                        return "Enter valid Email";
                      }

                      return null;
                    },
                    keyboardType: TextInputType
                        .emailAddress, // phonen-- gives number input
                    decoration: InputDecoration(
                      // enabledBorder: UnderlineInputBorder( // Unfocused underline
                      // borderSide: BorderSide(color: Color.fromARGB(255, 178, 103, 177)),
                      //  ), here the default color is grey
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: Color.fromARGB(255, 178, 103, 177),
                        ),
                      ),
                      prefixIcon: Icon(
                        Icons.email,
                        color: Color.fromARGB(255, 178, 103, 177),
                      ),
                      labelText: "Email",
                      labelStyle: TextStyle(
                        color: Color.fromARGB(255, 178, 103, 177),
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10.0,
                    vertical: 10.0,
                  ), //only(left:10.0,right:10.0),
                  child: TextFormField(
                    onSaved: (value) {
                      _password = value ?? '';
                    },

                    validator: (password) {
                      if (password == null || password.isEmpty) {
                        return "Please Enter Password";
                      } else if (password.length < 8 || password.length > 8) {
                        return "Password must have 8 characters";
                      }
                      return null;
                    },
                    obscureText: true,
                    decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: Color.fromARGB(255, 178, 103, 177),
                        ),
                      ),
                      prefixIcon: Icon(
                        Icons.lock_open,
                        color: Color.fromARGB(255, 178, 103, 177),
                      ),
                      labelText: "Password",
                      labelStyle: TextStyle(
                        color: Color.fromARGB(255, 178, 103, 177),
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      forgetText,
                      style: TextStyle(
                        color: Color.fromARGB(255, 178, 103, 177),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.center,
                  child: ElevatedButton(
                    onPressed: () {
                      if (formKey.currentState?.validate() ?? false) {
                        //validate() is called only if currentState is not null or else treat it as false
                        // ignore: avoid_print
                        // print("Valid");
                        formKey.currentState?.save();
                        if (_email == "test@gmail.com" &&
                            _password == "12345678") {
                          FocusScope.of(context).unfocus();
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => HomeScreen(),
                            ),
                          );
                        } else {
                          print("Invalid entries");
                        }
                      }
                    },
                    child: Text(
                      loginText,
                      style: TextStyle(
                        color: Color.fromARGB(255, 178, 103, 177),
                      ),
                    ),
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account?",
                      style: TextStyle(
                        color: Color.fromARGB(255, 178, 103, 177),
                      ),
                    ),
                    TextButton(onPressed: () {}, child: Text("Create Account")),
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

