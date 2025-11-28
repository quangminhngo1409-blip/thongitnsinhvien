import 'package:flutter/material.dart';

void main() {
  runApp(const FamilyInfoForm());
}

class FamilyInfoForm extends StatelessWidget {
  const FamilyInfoForm({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Thông tin nhân thân")),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Expanded(child: FamilyColumn()),
              SizedBox(width: 16),
              Expanded(child: FamilyColumn()),
            ],
          ),
        ),
      ),
    );
  }
}

class FamilyColumn extends StatelessWidget {
  const FamilyColumn({super.key});

  InputDecoration _dec(String label) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(4)),
      filled: true,
      fillColor: Colors.grey.shade200,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          TextField(decoration: _dec("Họ và tên nhân thân")),
          const SizedBox(height: 12),

          // Dropdown: Mối quan hệ
          DropdownButtonFormField<String>(
            decoration: _dec("Mối quan hệ"),
            items: const [
              DropdownMenuItem(value: "Cha", child: Text("Cha")),
              DropdownMenuItem(value: "Mẹ", child: Text("Mẹ")),
              DropdownMenuItem(value: "Anh", child: Text("Anh")),
              DropdownMenuItem(value: "Chị", child: Text("Chị")),
              DropdownMenuItem(value: "Em", child: Text("Em")),
            ],
            onChanged: (v) {},
          ),
          const SizedBox(height: 12),

          TextField(decoration: _dec("Quốc tịch")),
          const SizedBox(height: 12),

          TextField(decoration: _dec("Năm sinh")),
          const SizedBox(height: 12),

          TextField(decoration: _dec("Nghề nghiệp")),
          const SizedBox(height: 12),

          TextField(decoration: _dec("Chức vụ")),
          const SizedBox(height: 12),

          TextField(decoration: _dec("Số điện thoại di động")),
          const SizedBox(height: 12),

          TextField(decoration: _dec("Hộ khẩu thường trú")),
          const SizedBox(height: 12),

          TextField(decoration: _dec("Địa chỉ nơi đang cư trú")),
          const SizedBox(height: 12),

          TextField(decoration: _dec("Địa chỉ cơ quan/quận")),
          const SizedBox(height: 12),

          // Dropdown Dân tộc
          DropdownButtonFormField<String>(
            decoration: _dec("Dân tộc"),
            items: const [
              DropdownMenuItem(value: "Kinh", child: Text("Kinh")),
              DropdownMenuItem(value: "Tày", child: Text("Tày")),
              DropdownMenuItem(value: "Nùng", child: Text("Nùng")),
            ],
            onChanged: (v) {},
          ),
          const SizedBox(height: 12),

          // Dropdown Tôn giáo
          DropdownButtonFormField<String>(
            decoration: _dec("Tôn giáo"),
            items: const [
              DropdownMenuItem(value: "Không", child: Text("Không")),
              DropdownMenuItem(value: "Phật giáo", child: Text("Phật giáo")),
              DropdownMenuItem(value: "Thiên Chúa", child: Text("Thiên Chúa")),
            ],
            onChanged: (v) {},
          ),
        ],
      ),
    );
  }
}
