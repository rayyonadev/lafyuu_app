
import 'package:books/src/ui/main/main_screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main()async{
  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences preferences = await SharedPreferences.getInstance();
  String token  = preferences.getString("access")??"";
  runApp(MyApp(token: token,));
}

class MyApp extends StatelessWidget {
  final String token;
  const MyApp({super.key, required this.token});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
     home:MainScreen(),
    );
  }
}
