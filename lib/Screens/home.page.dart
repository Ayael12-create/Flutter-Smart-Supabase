import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'login.page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 226, 56, 56),
        centerTitle: true,
        title: const Text(
          "Home Page",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 30,
          ),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color.fromARGB(255, 91, 32, 91),
                    Color.fromARGB(255, 252, 234, 80),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    backgroundImage: AssetImage('images/image.png'),
                    radius: 30,
                  ),
                  SizedBox(height: 10),
                  Text(
                    "ayaelmoussaoui@gmail.com",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.smart_toy, color: Colors.teal),
              title: const Text('AI Chat'),
              onTap: () {
                Navigator.pushNamed(context, '/ai-chat');
              },
            ),
            const Divider(color: Colors.purpleAccent, thickness: 3),
            ListTile(
              leading: const Icon(Icons.chat, color: Colors.blue),
              title: const Text('Covid tracker'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            const Divider(color: Colors.purpleAccent, thickness: 3),
            ListTile(
              leading: const Icon(Icons.account_circle, color: Colors.orange),
              title: const Text('Profile'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            const Divider(color: Colors.purpleAccent, thickness: 3),
            ListTile(
              leading: const Icon(Icons.settings, color: Colors.indigo),
              title: const Text('Settings'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            const Divider(color: Colors.purpleAccent, thickness: 3),
            ListTile(
              leading: Icon(Icons.logout, color: Colors.pink),
              title: Text("Logout"),
              onTap: () async {
                // 1. Fermer le menu Drawer
                Navigator.pop(context);

                // 2. Déconnecter l'utilisateur de Firebase
                await Supabase.instance.client.auth.signOut();

                // 3. Rediriger vers Login Page
                if (!context.mounted) return;

                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) =>Loginpage()),
                  (route) => false,
                );
              },
            ),
            const Divider(color: Colors.purpleAccent, thickness: 3),
          ],
        ),
      ),
      body: const Center(
        child: Text(
          "Welcome to the home Page",
          style: TextStyle(
            color: Colors.purple,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
