import 'package:flutter/material.dart';

class ResponsiveScreen extends StatelessWidget {
  const ResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Responsive / Expanded')),
      body: Column(
        children: [
          Container(
            height: 100,
            color: Colors.blue,
            child: const Center(child: Text('Fixed Height: 100')),
          ),
          Expanded(
            child: Container(
              color: Colors.amber,
              child: const Center(child: Text('Expanded (Takes remaining space)')),
            ),
          ),
          Container(
            height: 100,
            color: Colors.blue,
            child: const Center(child: Text('Fixed Height: 100')),
          ),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: Container(
                  height: 100,
                  color: Colors.red,
                  child: const Center(child: Text('Flex: 2')),
                ),
              ),
              Expanded(
                flex: 1,
                child: Container(
                  height: 100,
                  color: Colors.green,
                  child: const Center(child: Text('Flex: 1')),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
