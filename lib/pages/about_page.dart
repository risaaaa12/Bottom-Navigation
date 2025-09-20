import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('About Me'),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Padding( // Added Padding for some spacing around the content
        padding: const EdgeInsets.all(16.0),
        child: Center( // To center the content if it doesn't fill the screen
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // Centers content vertically in the Column
            crossAxisAlignment: CrossAxisAlignment.center, // Centers content horizontally in the Column
            children: <Widget>[
              // Profile Image
              CircleAvatar( // Using CircleAvatar for a circular profile picture
                radius: 80, // Adjust size as needed
                backgroundImage: AssetImage(''), // Replace with your image path
                // You can also use a fallback if the image fails to load, or a background color
                // backgroundColor: Colors.grey[300],
              ),
              SizedBox(height: 24), // Spacing between image and name

              // Name
              Text(
                'CLARRIESSE B. PELINTA', // Replace with your name
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8), // Spacing between name and title/bio

              // Title or Short Bio
              Text(
                'BSIT STUDENT', // Replace with your title or short bio
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey[700],
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24), // Spacing between title and detailed description

              // Detailed Description
              Text(
                'Live in Catmon, Malabon City |'
                    ' 21 Years old |'
                    ' kung kaya ng iba, pagawa mo sa kanila.', // Replace with your detailed description
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                  height: 1.5, // Line height for better readability
                ),
                textAlign: TextAlign.center, // Or TextAlign.justify for a more block-like text
              ),
              SizedBox(height: 16),
              // You can add more Text widgets or other widgets here
            ],
          ),
        ),
      ),
    );
  }
}