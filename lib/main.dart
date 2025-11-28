import 'package:flutter/material.dart';

void main() {
  runApp(const StudentUpdatePage());
}

class StudentUpdatePage extends StatelessWidget {
  const StudentUpdatePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primarySwatch: Colors.blue, // Defines the primary color palette
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.indigo, // Custom background color for AppBar
          foregroundColor: Colors.white, // Text and icon color in AppBar
        ),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text("Cập nhật thông tin sinh viên")),

        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Thông tin cá nhân",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              // Họ đệm
              TextField(
                decoration: const InputDecoration(
                  labelText: "Họ đệm",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              // Tên
              TextField(
                decoration: const InputDecoration(
                  labelText: "Tên",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              // Ngày sinh
              TextField(
                decoration: const InputDecoration(
                  labelText: "Ngày sinh",
                  hintText: "dd/mm/yyyy",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              // Dân tộc
              DropdownButtonFormField(
                decoration: const InputDecoration(
                  labelText: "Dân tộc",
                  border: OutlineInputBorder(),
                ),
                items: ["Kinh", "Tày", "Nùng"]
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (_) {},
              ),
              const SizedBox(height: 12),

              // Tôn giáo
              DropdownButtonFormField(
                decoration: const InputDecoration(
                  labelText: "Tôn giáo",
                  border: OutlineInputBorder(),
                ),
                items: ["Không", "Phật giáo", "Thiên chúa giáo"]
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (_) {},
              ),
              const SizedBox(height: 12),

              // Số CMND
              TextField(
                decoration: const InputDecoration(
                  labelText: "Số CMND",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              // Số điện thoại
              TextField(
                decoration: const InputDecoration(
                  labelText: "Số điện thoại",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),

              const Text(
                "Địa chỉ sinh sống",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              TextField(
                decoration: const InputDecoration(
                  labelText: "Địa chỉ nơi đang cư trú",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              TextField(
                decoration: const InputDecoration(
                  labelText: "Hộ khẩu thường trú",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              TextField(
                decoration: const InputDecoration(
                  labelText: "Địa chỉ cơ quan",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),

              const Text(
                "Thông tin ngân hàng",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              TextField(
                decoration: const InputDecoration(
                  labelText: "Số tài khoản",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              TextField(
                decoration: const InputDecoration(
                  labelText: "Tên chủ tài khoản",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              DropdownButtonFormField(
                decoration: const InputDecoration(
                  labelText: "Ngân hàng",
                  border: OutlineInputBorder(),
                ),
                items: ["MB Bank", "Vietcombank", "Techcombank", "ACB"]
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (_) {},
              ),
              const SizedBox(height: 30),

              // Nút Lưu
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  child: const Text("Lưu thông tin"),
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
