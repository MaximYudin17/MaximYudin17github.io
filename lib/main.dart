import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Layout Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
      ),
      body: Column(
        children: [
          // Первый Container
          Container(
            width: double.infinity, // Занимает всю ширину
            height: 100,
            color: Colors.blue,
            child: const Center(
              child: Text(
                'Первый контейнер',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          
          // Row с тремя Text элементами
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  'Текст 1',
                  style: TextStyle(fontSize: 16),
                ),
                Text(
                  'Текст 2',
                  style: TextStyle(fontSize: 16),
                ),
                Text(
                  'Текст 3',
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
          
          // Expanded с Row и CircleAvatar
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.green,
                  child: Text(
                    'A1',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                CircleAvatar(
                  radius: 60,
                  backgroundImage: NetworkImage(
                    'https://images.unsplash.com/photo-1541963463532-d68292c34b19?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=200&q=80',
                  ),
                ),
              ],
            ),
          ),
          
          // Второй Container
          Container(
            width: double.infinity,
            height: 80,
            color: Colors.red,
            child: const Center(
              child: Text(
                'Второй контейнер',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Обработчик нажатия
          print('Button pressed!');
        },
        tooltip: 'Нажми меня',
        child: const Icon(Icons.add),
      ),
    );
  }
}