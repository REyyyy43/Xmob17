import 'package:flutter/material.dart';

class ColumnsLayout extends StatelessWidget {
  const ColumnsLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Columns Layout'),
      ),
      body: Column(
        children: [
          Container(
            color: Colors.red,
            height: 100,
            width: double.infinity,
            child: const Center(
              child: Text(
                'Column 1',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),
          Container(
            color: Colors.green,
            height: 100,
            width: double.infinity,
            child: const Center(
              child: Text(
                'Column 2',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),
          Container(
            color: Colors.blue,
            height: 100,
            width: double.infinity,
            child: const Center(
              child: Text(
                'Column 3',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}