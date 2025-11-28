import 'dart:ui';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      child: Column(
        children: [
          Row(
            children: const [
              SizedBox(
                width: 80,
                child: Text(
                  'thong tin ca nhan',
                  style: TextStyle.new(fontSize: 10, color: Colors.cyan),
                ),
              ),
            ],
          ),
          Row(
            children: const [
              SizedBox(
                width: 80,
                child: Text(
                  'Bằng cấp',
                  style: TextStyle.new(fontSize: 10, color: Colors.cyan),
                ),
              ),
            ],
          ),
          Row(
            children: const [
              SizedBox(
                width: 80,
                child: Text(
                  'quan hệ gia đình',
                  style: TextStyle.new(fontSize: 10, color: Colors.cyan),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
