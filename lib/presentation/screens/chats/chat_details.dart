import 'package:flutter/material.dart';

class ChatDetailsScreen extends StatelessWidget {
  final String chatId;

  const ChatDetailsScreen({super.key, required this.chatId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Chat $chatId')),
      body: Center(child: Text('Chat Details: $chatId')),
    );
  }
}

