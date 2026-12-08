import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'Screens/ai_chat.page.dart';
import 'Screens/login.page.dart';
import 'Screens/register.page.dart';
import 'Screens/home.page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://jxcaoaanhrhidkjxqgvy.supabase.co',
    publishableKey: 'sb_publishable_nQgOjft_gpqA0-VPjoCnfQ_5rekmoy6',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/login',
      routes: {
        '/login': (context) => const Loginpage(),
        '/register': (context) => const RegisterPage(),
        '/home': (context) => const HomePage(),
        '/ai-chat': (context) => AIChatPage(),
      },
    );
  }
}