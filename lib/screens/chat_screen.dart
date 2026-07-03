import 'package:flutter/material.dart';

class ChatScreen extends StatelessWidget {
  final String name;

  const ChatScreen({
    super.key,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffECE5DD),

      appBar: AppBar(
        backgroundColor: const Color(0xff075E54),
        foregroundColor: Colors.white,

        titleSpacing: 0,

        title: Row(
          children: [
            const CircleAvatar(
              radius: 18,
              child: Icon(Icons.person),
            ),

            const SizedBox(width: 10),

            Text(name),
          ],
        ),

        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.videocam),
          ),

          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.call),
          ),

          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_vert),
          ),
        ],
      ),

      body: Column(
        children: [

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(15),
              children: [

                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    margin: const EdgeInsets.only(bottom: 10),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: const Text("Hola 👋"),
                  ),
                ),

                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    margin: const EdgeInsets.only(bottom: 10),

                    decoration: BoxDecoration(
                      color: Color(0xffDCF8C6),
                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: const Text("Hola, ¿cómo estás?"),
                  ),
                ),

                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    margin: const EdgeInsets.only(bottom: 10),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: const Text("Todo bien"),
                  ),
                ),
              ],
            ),
          ),

          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 8,
            ),

            child: Row(
              children: [

                const Icon(Icons.emoji_emotions_outlined),

                const SizedBox(width: 8),

                const Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Mensaje",
                      border: InputBorder.none,
                    ),
                  ),
                ),

                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.attach_file),
                ),

                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.camera_alt),
                ),

                const CircleAvatar(
                  backgroundColor: Color(0xff25D366),
                  child: Icon(
                    Icons.mic,
                    color: Colors.white,
                  ),
                ),
                              ],
            ),
          )
        ],
      ),
    );
  }
}