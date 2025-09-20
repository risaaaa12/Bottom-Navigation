import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome Home'),
        backgroundColor: Colors.blue, // Or Theme.of(context).primaryColor
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0), // Add some padding around the content
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start, // Align content to the top
          crossAxisAlignment: CrossAxisAlignment.stretch, // Make children stretch horizontally
          children: <Widget>[
            // 1. Welcome Message
            Text(
              'Hello Guys!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 12),
            Text(
              'What would you like to do today?',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[700],
              ),
            ),
            SizedBox(height: 40), // Space before the action cards

            // 2. Simple Action Cards/Buttons
            _buildActionCard(
              context,
              icon: Icons.info_outline,
              title: 'About Us',
              color: Colors.green,
              onTap: () {
                // TODO: Navigate to About Page or show info
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('About Us Tapped!')));
              },
            ),
            SizedBox(height: 20),
            _buildActionCard(
              context,
              icon: Icons.settings,
              title: 'Settings',
              color: Colors.orange,
              onTap: () {
                // TODO: Navigate to Settings Page
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Settings Tapped!')));
              },
            ),
            SizedBox(height: 20),
            _buildActionCard(
              context,
              icon: Icons.article_outlined, // Example: for a blog or articles section
              title: 'View Articles',
              color: Colors.purple,
              onTap: () {
                // TODO: Navigate to Articles Page
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('View Articles Tapped!')));
              },
            ),
            // You can add more simple buttons or cards here
          ],
        ),
      ),
    );
  }

  // Helper widget to build consistent action cards
  Widget _buildActionCard(BuildContext context, {required IconData icon, required String title, required Color color, required VoidCallback onTap}) {
    return Card(
      elevation: 3.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: <Widget>[
              Icon(icon, size: 30, color: color),
              SizedBox(width: 20),
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Spacer(), // Pushes the arrow to the right
              Icon(Icons.arrow_forward_ios, color: Colors.grey[400], size: 16),
            ],
          ),
        ),
      ),
    );
  }
}