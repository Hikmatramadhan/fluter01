import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  //field
  late TextEditingController _controller;

  //method init
  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(); //inisialisasi field late
  }

  //method hapus
  @override
  void dispose() {
    _controller.dispose(); //harus di atas dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: 'Cari',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20), //jarak textFieled dan button
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('data: ${_controller.text}')),
                );
              },
              child: Text('OK'),
            ),
          ],
        ),
      ),
    );
  }
}
