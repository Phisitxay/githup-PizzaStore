import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.only(top: 60, left: 20, right: 20, bottom: 20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue[900]!, Colors.blue[700]!],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: NetworkImage('https://via.placeholder.com/150'), // รูปโปรไฟล์
                ),
                SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("User", style: TextStyle(color: Colors.white70, fontSize: 14)),
                    Text("Tom", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                    Text("", style: TextStyle(color: Colors.white70, fontSize: 14)),
                  ],
                ),
              ],
            ),
          ),
          
          Expanded(
            child: ListView(
              children: [
                _buildMenuItem(Icons.verified_user, "", Colors.orange),
                _buildMenuItem(Icons.egg, "", Colors.yellow[700]!),
                _buildMenuItem(Icons.list_alt, "", Colors.blue),
                _buildMenuItem(Icons.store, "", Colors.blue),
                _buildMenuItem(Icons.history, "", Colors.blue),
                _buildMenuItem(Icons.favorite_border, "", Colors.redAccent),
                _buildMenuItem(Icons.language, "(TH)", Colors.grey),
                _buildMenuItem(Icons.help_outline, "", Colors.grey),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50),
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text("Log out", style: TextStyle(color: Colors.blue[900])),
                    style: OutlinedButton.styleFrom(side: BorderSide(color: Colors.blue[100]!)),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title, Color iconColor) {
    return ListTile(
      leading: Icon(icon, color: iconColor),
      title: Text(title),
      trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: () {},
    );
  }
}