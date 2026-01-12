import 'package:flutter/material.dart';
import 'package:converter/screens/converterScreen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final conversions = [
      {'name': 'Время', 'type': 'time'},
      {'name': 'Длина', 'type': 'length'},
      {'name': 'Масса', 'type': 'weight'},
      {'name': 'Скорость', 'type': 'speed'},
      {'name': 'Валюта', 'type': 'currency'},
      {'name': 'Информация', 'type': 'information'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Converter'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.green[700],  // ← тёмно-зелёный
      ),
      backgroundColor: Colors.grey[50],  // ← светлый фон
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: conversions.length,
        itemBuilder: (context, index) {
          final conv = conversions[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.green[300]!,
                  width: 2,
                ),
              ),
              child: ListTile(
                title: Text(
                  conv['name'] as String,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                trailing: Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.green[700],
                  size: 20,
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    PageRouteBuilder(
                      transitionDuration: Duration.zero,
                      pageBuilder: (context, animation, secondaryAnimation) =>
                          ConverterScreen(type: conv['type'] as String, name: conv['name'] as String),
                    ),
                  );

                },
              ),
            ),
          );
        },
      ),
    );
  }
}