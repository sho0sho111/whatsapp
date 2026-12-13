import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WhatsAppScreen(),
    );
  }
}

class Message {
  final String text;
  final bool isMe;

  const Message(this.text, this.isMe);
}

const messages = [
  Message('Hello!', false),
  Message(
    'Hey! Have you ever thought about how random moments can sometimes turn into the best memories? It is like the universe loves to surprise us when we least expect it!',
    false,
  ),
];

class WhatsAppScreen extends StatelessWidget {
  const WhatsAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF181818),
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              const SizedBox(height: 16),
              const ChatHeader(),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.separated(
                  itemBuilder: buildMessageItem,
                  itemCount: messages.length,
                  separatorBuilder: buildSeparator,
                ),
              ),
              const InputBar(),
            ],
          ),
        ),
      ),
    );
  }
}class ChatHeader extends StatelessWidget {
  const ChatHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor: Color(0xFF168C4B),
          child: Icon(Icons.person, color: Colors.white),
        ),
        SizedBox(width: 12),
        Text(
          'User Name',
          style: TextStyle(
            color: Color(0xFF168C4B),
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        Spacer(),
        Icon(Icons.call, color: Color(0xFF168C4B), size: 22),
        SizedBox(width: 16),
        Icon(Icons.videocam, color: Color(0xFF168C4B), size: 22),
        SizedBox(width: 16),
        Icon(Icons.more_vert, color: Color(0xFF168C4B), size: 22),
      ],
    );
  }
}

Widget buildMessageItem(BuildContext context, int index) {
  final message = messages[index];
  const r = Radius.circular(16);
  const z = Radius.zero;

  return Align(
    alignment: message.isMe ? Alignment.centerRight : Alignment.centerLeft,
    child: Container(
      constraints: const BoxConstraints(maxWidth: 320),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: message.isMe
            ? const Color(0xFF232D36)
            : const Color(0xFF168C4B),
        borderRadius: BorderRadius.only(
          topLeft: message.isMe ? r : z,
          topRight: message.isMe ? z : r,
          bottomLeft: r,
          bottomRight: r,
        ),
      ),
      child: Text(
        message.text,
        style: const TextStyle(color: Colors.white, fontSize: 16),
      ),
    ),
  );
}

Widget buildSeparator(BuildContext context, int index) {
  return const SizedBox(height: 12);
}class InputBar extends StatelessWidget {
  const InputBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: Color(0xFF168C4B),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.camera_alt,
              color: Colors.white,
              size: 22,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              style: const TextStyle(color: Colors.white, fontSize: 12),
              decoration: InputDecoration(
                hintText: 'Type a message...',
                hintStyle: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                suffixIcon: const Icon(
                  Icons.send,
                  color: Color(0xFF168C4B),
                  size: 20,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(color: Color(0xFF168C4B)),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: Color(0xFF168C4B),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.mic, color: Colors.white, size: 22),
          ),
        ],
      ),
    );
  }
}