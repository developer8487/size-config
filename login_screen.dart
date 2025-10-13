import 'dart:io';


import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:future_progress_dialog/future_progress_dialog.dart';
import 'package:m_suresh/FingerprintAuth/auth.dart';
import 'package:m_suresh/component/SizeConfig.dart';
import 'package:m_suresh/component/internet_connection.dart';
import 'package:m_suresh/component/networking.dart';
import 'package:m_suresh/screen/createPin_screen.dart';
import 'package:m_suresh/screen/forgotPassword_screen.dart';
import 'package:m_suresh/screen/home_screen.dart';
import 'package:m_suresh/screen/register_screen.dart';
import 'package:m_suresh/widget/api.dart';
import 'package:m_suresh/widget/app_button.dart';
import 'package:m_suresh/widget/app_text_field.dart';
import 'package:m_suresh/widget/color.dart';
import 'package:m_suresh/widget/text.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

class LoginScreen extends StatefulWidget {
  static const String id = "login_screen";
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isRememberme = false;
  bool obscure = true;
  String id = '';
  String username = '';
  String password = '';
  String device = 'IOS';

  void rememberMeCheckbox() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    setState(() {
      username = prefs.getString('username')!;
      password = prefs.getString('password')!;
      isRememberme = prefs.getBool('isRememberme')!;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    InternetConnectionCheck.internetCheck();

    rememberMeCheckbox();
    if (Platform.isAndroid) {
      setState(() {
        device = "ANDROID";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    SizeConfig().init(context);
    return WillPopScope(
      onWillPop: () async {
        SystemNavigator.pop();
        return false;
      },
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.white,
        body: Column(
          children: [
            Container(
              height: SizeConfig.safeBlockVertical! * 45.0,
              width: SizeConfig.safeBlockHorizontal! * 100,
              decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage('images/BG.png'), fit: BoxFit.cover),
              ),
              child: Column(
                  // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 25.0, top: 40),
                      child: Container(
                        width: SizeConfig.safeBlockHorizontal! * 60,
                        height: SizeConfig.safeBlockVertical! * 20,
                        child: Image.asset(
                          'images/logo.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                          gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          LIGHTBLUE_COLOR,
                          Colors.white,
                        ],
                      )),
                      child: Padding(
                        padding: EdgeInsets.only(left: 25.0, top: 5, bottom: 5),
                        child: HeaderText(
                            text: "Welcome Back To \nM.suresh",
                            textColor: Colors.white,
                            Size: 6.5,
                            bold: false),
                      ),
                    ),
                  ]),
            ),
            Expanded(
              child: ListView(
                scrollDirection: Axis.vertical,
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 25.0, right: 25),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        TitleText(
                            text: "LOG IN",
                            textColor: DARKBLUE_COLOR,
                            Size: 6.5,
                            bold: true),
                        SizedBox(
                          height: 10,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                              left: 15.0, right: 15, top: 20),
                          child: AppTextField(
                              hint: "Email Id",
                              controller: TextEditingController(text: username),
                              onChanged: (value) {
                                username = value;
                              },
                              prefixIcon: Icon(
                                Icons.mail_outline,
                                color: LIGHTBLUE_COLOR,
                              )),
                        ),
                        Padding(
                          padding:
                              EdgeInsets.only(left: 15.0, right: 15, top: 20),
                          child: AppTextField(
                            hint: "Password",
                            controller: TextEditingController(text: password),
                            onChanged: (value) {
                              password = value;
                            },
                            obscureText: obscure,
                            prefixIcon: Icon(
                              Icons.lock_outline,
                              color: LIGHTBLUE_COLOR,
                            ),
                            suffixIcon: InkWell(
                              onTap: () {
                                setState(() {
                                  obscure ? obscure = false : obscure = true;
                                });
                              },
                              child: Icon(
                                obscure
                                    ? Icons.visibility_off_sharp
                                    : Icons.visibility_sharp,
                                color: obscure ? appGrey : GOLD_COLOR,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                         height: height > 950.0 ?15:10,
                        ),
                        Padding(
                          padding: EdgeInsets.only(
                            left: 15.0,
                            right: 15,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Theme(
                                data: Theme.of(context).copyWith(
                                  unselectedWidgetColor: BLUE_COLOR_DARK,
                                ),
                                child: SizedBox(
                                  width: 35.0,
                                  height: 35.0,
                                  child: Transform.scale(
                                    scale: 1,
                                    child: Checkbox(
                                        checkColor: WHITE_COLOR,
                                        activeColor:
                                            DARKBLUE_COLOR.withOpacity(0.70),
                                        value: isRememberme,
                                        onChanged: (newvalue) {
                                          setState(() {
                                            isRememberme = newvalue!;
                                          });
                                        }),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.only(
                                  top: SizeConfig.safeBlockVertical! * 0.17,
                                ),
                                child: Text(
                                  "Remember Me",
                                  style: TextStyle(
                                    color: BLUE_COLOR_DARK,
                                    fontFamily: "REG",
                                    letterSpacing: 0.5,
                                    fontSize:
                                    height>950.0?20.0:SizeConfig.safeBlockHorizontal! * 3.5,
                                  ),
                                ),
                              ),
                              Expanded(
                                  child: SizedBox(
                                width: 20,
                              )),
                              InkWell(
                                  onTap: () {
                                    Navigator.push(context,
                                        MaterialPageRoute(builder: (context) {
                                      return ForgotPassword();
                                    }));
                                  },
                                  child: Text(
                                    "Forgot password?",
                                    textAlign: TextAlign.end,
                                    style: TextStyle(
                                      color: DARKBLUE_COLOR.withOpacity(0.70),
                                      fontSize:
                                      height>950.0?20.0:SizeConfig.safeBlockHorizontal! * 3.5,
                                      letterSpacing: 0.5,
                                      fontFamily: "REG",
                                    ),
                                  ))
                            ],
                          ),
                        ),
                        SizedBox(
                          height: height > 950.0 ?15:10,
                        ),
                        Center(
                          child: AppElevatedButton(
                            height: SizeConfig.safeBlockVertical! * 5.0,
                            width: SizeConfig.blockSizeHorizontal! * 80,
                            onPressed: () {
                              InternetConnectionCheck.internetCheck();
                              print(device);
                              Future getFuture() {
                                return Future(() async {
                                  NetworkHelper networkHelper = NetworkHelper(
                                      query:
                                          '$BASE_URL/login?User=$username&Pass=$password&Source=$device&DeviceId=$id',
                                      paramDic: "");

                                  var deta = await networkHelper.getData();
                                  print(deta);

                                  int token = (deta['LoginResult'][0]['TOKEN']);
                                  String log = deta['LoginResult'][0]['Code'];

                                  // if (log == '0') {
                                  //     showTopSnackBar(
                                  //        context,
                                  //     CustomSnackBar.error(
                                  //       message:
                                  //       "Your login id or password is incorrect, please try again.",
                                  //     ),
                                  //   );
                                  //
                                  //   // return Fluttertoast.showToast(
                                  //   //     msg:
                                  //   //         "Your login id or password is incorrect, please try again.",
                                  //   //     toastLength: Toast.LENGTH_SHORT,
                                  //   //     gravity: ToastGravity.CENTER,
                                  //   //     timeInSecForIosWeb: 3,
                                  //   //     backgroundColor: Colors.black,
                                  //   //     textColor: Colors.white,
                                  //   //     fontSize: 16.0);
                                  // }

                                  int hold =
                                      deta['LoginResult'][0]['HOLD_DURATION'];

                                  if (log == '1') {
                                    if (isRememberme) {
                                      rememberMe(
                                        user: username,
                                        pass: password,
                                        DELETE_USER: username,
                                        token: token,
                                        displayName: deta['LoginResult'][0]
                                            ['DISPLAY_NAME'],
                                        email: deta['LoginResult'][0]['EMAIL_ID'],
                                        user_type: deta['LoginResult'][0]
                                            ['USER_TYPE'],
                                        client: deta['LoginResult'][0]
                                            ['PARTY_SEQ'],
                                        hold: hold,
                                        seller: deta['LoginResult'][0]
                                            ['SELLER_DISPLAY_NAME'],
                                        isRememberMe: isRememberme,
                                        mobile: deta['LoginResult'][0]
                                            ['SELLER_PHONE_NO'],
                                        seller_email: deta['LoginResult'][0]
                                            ['SELLER_EMAIL_ID'],
                                        buy: deta['LoginResult'][0]['BUY_ALLOW'],
                                      );
                                    } else {
                                      rememberMe(
                                        user: '',
                                        pass: '',
                                        DELETE_USER: username,
                                        token: token,
                                        displayName: deta['LoginResult'][0]
                                            ['DISPLAY_NAME'],
                                        email: deta['LoginResult'][0]['EMAIL_ID'],
                                        user_type: deta['LoginResult'][0]
                                            ['USER_TYPE'],
                                        client: deta['LoginResult'][0]
                                            ['PARTY_SEQ'],
                                        hold: hold,
                                        seller: deta['LoginResult'][0]
                                            ['SELLER_DISPLAY_NAME'],
                                        isRememberMe: isRememberme,
                                        mobile: deta['LoginResult'][0]
                                            ['SELLER_PHONE_NO'],
                                        seller_email: deta['LoginResult'][0]
                                            ['SELLER_EMAIL_ID'],
                                        buy: deta['LoginResult'][0]['BUY_ALLOW'],
                                      );
                                    }

                                    return Navigator.push(context,
                                        MaterialPageRoute(builder: (context) {
                                      return HomeScreen(token: token.toString());
                                    }));
                                  } else {
                                    showTopSnackBar(
                                      context,
                                      CustomSnackBar.error(
                                        message:
                                        "Your login id or password is incorrect, please try again.",
                                      ),
                                    );
                                  }
                                });
                              }

                              showDialog(
                                context: context,
                                builder: (context) => FutureProgressDialog(
                                  getFuture(),
                                  decoration: BoxDecoration(
                                    color: Colors.transparent,
                                  ),
                                  progress: SpinKitFadingCircle(
                                    color: DARKBLUE_COLOR,
                                  ),
                                  // progress: SizedBox(
                                  //
                                  //   width: 50,
                                  //   height: 50,
                                  //   child: Stack(
                                  //     alignment: Alignment.center,
                                  //     children: [
                                  //       Image.asset(
                                  //         // you can replace this with Image.asset
                                  //         'images/DD.png',
                                  //         fit: BoxFit.cover,
                                  //         height: 30,
                                  //         width: 30,
                                  //       ),
                                  //       // you can replace
                                  //       const CircularProgressIndicator(
                                  //         valueColor: AlwaysStoppedAnimation<Color>(DARKBLUE_COLOR),
                                  //         strokeWidth: 0.7,
                                  //       ),
                                  //     ],
                                  //   ),
                                  // ),
                                  // message: Text('Loading..'),
                                ),
                              );
                            },
                            text: "Log In",
                            borderRadius: 8,
                          ),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  InkWell(
                    onTap: () async {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) {
                            return CreatePin(forgotPin: false,);
                          }));

                      // bool isAuthenticated = await AuthService.authenticateUser();
                      // if (isAuthenticated) {
                      //   Navigator.push(context,
                      //       MaterialPageRoute(builder: (context) {
                      //         return CreatePin(forgotPin: false,);
                      //       }));
                      // } else {
                      //   ScaffoldMessenger.of(context).showSnackBar(
                      //     const SnackBar(
                      //       content: Text('Authentication failed.'),
                      //     ),
                      //   );
                      // }
                    },
                    child: Container(
                      height: 60,
                      width: double.infinity,
                      color: LIGHTBLUE_COLOR.withOpacity(0.40),
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            SizedBox(
                              width: 40,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                  border: Border.all(
                                      color: Colors.white, width: 2.0)),
                              child: Icon(Icons.fingerprint_rounded,
                                  size: 40, color: Colors.white),
                            ),
                            NormalText(
                                text: "Please add finger print & Pin",
                                textColor: Colors.white,
                                Size: 4.0,
                                bold: false),
                            SizedBox(
                              width: 40,
                            ),
                          ]),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),

                ],
              ),
            ),
          ],
        ),


        bottomNavigationBar: BottomAppBar(
          color: Colors.transparent,
          elevation: 0.0,
          child: Container(
            height: 50,
            child:  Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                HeaderText(
                    text: "Don't have an account?",
                    textColor: GOLD_COLOR,
                    Size: 3.5,
                    bold: false),
                SizedBox(
                  width: 5,
                ),
                InkWell(
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) {
                          return RegisterScreen();
                        }));
                  },
                  child: NormalText(
                    text: "Register".toUpperCase(),
                    textColor: LIGHTBLUE_COLOR,
                    Size: 3.5,
                    bold: false,
                  ),
                )
              ],
            ),),
        ),
      ),
    );
  }
}

void rememberMe({
  required String user,
  required String pass,
  required String DELETE_USER,
  required int token,
  required String displayName,
  required String email,
  required String user_type,
  required int client,
  required int hold,
  required String seller,
  required bool isRememberMe,
  required String mobile,
  required String seller_email,
  required int buy,

  // required int memo,
}) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  prefs.setString('username', user);
  prefs.setString('password', pass);
  prefs.setString('delete', DELETE_USER);
  prefs.setString('token', token.toString());
  prefs.setString('displayName', displayName);
  prefs.setString('email', email);
  prefs.setString('user_type', user_type);
  prefs.setString('client_name', client.toString());
  prefs.setString('hold_duration', hold.toString());
  prefs.setString('seller_name', seller);
  prefs.setBool('isRememberme', isRememberMe);

  prefs.setString('mobile', mobile);
  prefs.setString('seller_email', seller_email);
  prefs.setString('buy', buy.toString());
}


/*
*
*
*
*
**/
