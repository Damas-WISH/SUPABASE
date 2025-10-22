import 'package:flutter/material.dart';
import 'package:flutter_application_supabase/auth_gate.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async{

  WidgetsFlutterBinding.ensureInitialized();

  final supabaseUrl = "https://svlhyrgidpfucegtkpvo.supabase.co";
  final supabaseAnonKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InN2bGh5cmdpZHBmdWNlZ3RrcHZvIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjEwODM0NzcsImV4cCI6MjA3NjY1OTQ3N30.XDt6ioR44lRhAdzBFRE7e_4xnomurO6TBkqOMhyJhm4";


  await Supabase.initialize(
    url: supabaseUrl, 
    anonKey: supabaseAnonKey
  );

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: "Supabase Auth Demo",
      home: AuthGate(),
    );
  }
}
