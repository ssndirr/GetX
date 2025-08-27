import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final menus = [
      {
        "title": "Counter",
        "icon": Icons.add_circle_outline,
        "color": Colors.blue,
        "route": "counter",
      },
      {
        "title": "Form Pendaftaran",
        "icon": Icons.edit_document,
        "color": Colors.green,
        "route": "formpendaftaran",
      },
      {
        "title": "Post",
        "icon": Icons.article,
        "color": Colors.orange,
        "route": "post",
      },
      {
        "title": "Al-Qur'an",
        "icon": Icons.menu_book,
        "color": Colors.purple,
        "route": "alquran",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: menus.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 2 kolom
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 1,
          ),
          itemBuilder: (context, index) {
            final menu = menus[index];
            return GestureDetector(
              onTap: () => Get.toNamed(menu["route"] as String),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 4,
                color: (menu["color"] as Color).withOpacity(0.1),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      menu["icon"] as IconData,
                      size: 50,
                      color: menu["color"] as Color,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      menu["title"] as String,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
