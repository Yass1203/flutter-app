import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Home Page",
          style: TextStyle(color: Colors.white, fontSize: 40),
        ),
        backgroundColor: Colors.indigo,
      ),
      body: Center(
        child: Text(
          "Welcome to the Home Page",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.indigo, fontSize: 50),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blueAccent, Colors.pink, Colors.orange],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    backgroundImage: AssetImage("images/avatar.jpg"),
                    radius: 25,
                  ),
                  SizedBox(height: 10),
                  Text(
                    user?.displayName ?? "User Name",
                    style: TextStyle(
                      color: Colors.indigo,
                      fontSize: 25,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    user?.email ?? "email@example.com",
                    style: TextStyle(
                      color: Colors.indigo,
                      fontSize: 18,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              onTap: () => Navigator.pop(context),
              leading: Icon(
                Icons.coronavirus_outlined,
                color: Colors.green,
                size: 30,
              ),
              title: Text(
                "Covid Tracker",
                style: TextStyle(color: Colors.indigo, fontSize: 20),
              ),
            ),
            Divider(color: Colors.black, thickness: 2),
            ListTile(
              onTap: () => Navigator.pop(context),
              leading: Icon(Icons.chat, color: Colors.indigo, size: 25),
              title: Text(
                "Emsi Chatbot",
                style: TextStyle(color: Colors.indigo, fontSize: 20),
              ),
            ),
            Divider(color: Colors.black, thickness: 2),
            ListTile(
              onTap: () => Navigator.pop(context),
              leading: Icon(Icons.person, color: Colors.red, size: 30),
              title: Text(
                "Profile",
                style: TextStyle(color: Colors.indigo, fontSize: 20),
              ),
            ),
            Divider(color: Colors.black, thickness: 2),
            ListTile(
              onTap: () => Navigator.pop(context),
              leading: Icon(Icons.settings, color: Colors.blue, size: 30),
              title: Text(
                "Settings",
                style: TextStyle(color: Colors.indigo, fontSize: 20),
              ),
            ),
            Divider(color: Colors.black, thickness: 2),
            ListTile(
              onTap: () async {
                Navigator.pop(context);
                await FirebaseAuth.instance.signOut();
                Navigator.pushReplacementNamed(context, "/login");
              },
              leading: Icon(Icons.logout, color: Colors.yellow, size: 30),
              title: Text(
                "Logout",
                style: TextStyle(color: Colors.indigo, fontSize: 20),
              ),
            ),
            Divider(color: Colors.black, thickness: 2),
          ],
        ),
      ),
    );
  }
}
