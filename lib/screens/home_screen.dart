import 'package:flutter/material.dart';

import '../data/chat_data.dart';
import '../widgets/chat_tile.dart';
import 'updates_screen.dart';
import 'comuni_screen.dart';
import 'llama_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    Widget currentScreen;

    switch (selectedIndex) {
      case 0:
        currentScreen = ListView.builder(
          itemCount: chats.length,
          itemBuilder: (context, index) {
            final chat = chats[index];

            return ChatTile(
              name: chat.name,
              message: chat.message,
              time: chat.time,
            );
          },
        );
        break;

      case 1:
        currentScreen = const UpdatesScreen();
        break;

      case 2:
        currentScreen = const CommunitiesScreen();
        break;

      case 3:
        currentScreen = const LlamaScreen();
        break;

      default:
        currentScreen = const Center(
          child: Text("Error"),
        );
    }

    return Scaffold(
      appBar: AppBar(
  elevation: 0,
  backgroundColor: Colors.white,
  surfaceTintColor: Colors.white,

  title: const Text(
    "WhatsApp",
    style: TextStyle(
      color: Color(0xFF25D366),
      fontWeight: FontWeight.bold,
      fontSize: 28,
    ),
  ),

  actions: [
    IconButton(
      onPressed: () {},
      icon: const Icon(Icons.camera_alt_outlined),
      color: Colors.black87,
    ),
    IconButton(
      onPressed: () {},
      icon: const Icon(Icons.search),
      color: Colors.black87,
    ),
    PopupMenuButton(
      iconColor: Colors.black87,
      itemBuilder: (context) => const [
        PopupMenuItem(
          child: Text("Nuevo grupo"),
        ),
        PopupMenuItem(
          child: Text("Nueva difusión"),
        ),
        PopupMenuItem(
          child: Text("Dispositivos vinculados"),
        ),
        PopupMenuItem(
          child: Text("Mensajes destacados"),
        ),
        PopupMenuItem(
          child: Text("Configuración"),
        ),
      ],
    ),
  ],
),

      body: currentScreen,

      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF25D366),
        child: const Icon(
          Icons.chat,
          color: Colors.white,
        ),
      ),

      bottomNavigationBar: NavigationBar(
  height: 70,
  selectedIndex: selectedIndex,

  onDestinationSelected: (index) {
    setState(() {
      selectedIndex = index;
    });
  },

  destinations: const [

    NavigationDestination(
      icon: Icon(Icons.chat_outlined),
      selectedIcon: Icon(Icons.chat),
      label: "Chats",
    ),

    NavigationDestination(
      icon: Icon(Icons.update),
      label: "Actualizaciones",
    ),

    NavigationDestination(
      icon: Icon(Icons.groups_outlined),
      label: "Comunidades",
    ),

    NavigationDestination(
      icon: Icon(Icons.call_outlined),
      selectedIcon: Icon(Icons.call),
      label: "Llamadas",
    ),
  ],
),
    );
  }
}