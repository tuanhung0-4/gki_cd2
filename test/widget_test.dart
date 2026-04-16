import 'package:flutter/material.dart';

void main() {
  // Chạy ứng dụng với đối tượng MyApp (là một Widget)
  runApp(const MyApp());
}

// Lớp chính của ứng dụng, kế thừa StatelessWidget để trở thành một Widget
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quan Ly Sinh Vien',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const QuanLySinhVien(),
    );
  }
}

class QuanLySinhVien extends StatefulWidget {
  const QuanLySinhVien({super.key});

  @override
  State<QuanLySinhVien> createState() => _QuanLySinhVienState();
}

class _QuanLySinhVienState extends State<QuanLySinhVien> {
  // Bộ điều khiển lấy dữ liệu từ các ô nhập (TextField)
  final _nameController = TextEditingController();
  final _msvController = TextEditingController();
  final _ccController = TextEditingController();
  final _txController = TextEditingController();
  final _gkController = TextEditingController();
  final _ckController = TextEditingController();

  String _ketQua = "Chưa có dữ liệu";

  void _tinhDiem() {
    // Chuyển đổi text sang số, nếu trống thì mặc định là 0
    double cc = double.tryParse(_ccController.text) ?? 0;
    double tx = double.tryParse(_txController.text) ?? 0;
    double gk = double.tryParse(_gkController.text) ?? 0;
    double ck = double.tryParse(_ckController.text) ?? 0;

    // Công thức tính điểm tổng kết
    double tongKet = (cc * 0.1) + (tx * 0.2) + (gk * 0.2) + (ck * 0.5);
    String xepLoai = tongKet >= 4.0 ? "ĐẠT (Qua môn)" : "KHÔNG ĐẠT";

    // Cập nhật giao diện với setState
    setState(() {
      _ketQua = "Sinh viên: ${_nameController.text}\n"
          "Mã SV: ${_msvController.text}\n"
          "Tổng kết: ${tongKet.toStringAsFixed(2)}\n"
          "Kết quả: $xepLoai";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Quản lý điểm Sinh Viên")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildInput(_nameController, "Họ và tên"),
            _buildInput(_msvController, "Mã sinh viên"),
            _buildInput(_ccController, "Điểm chuyên cần (10%)", isNumber: true),
            _buildInput(_txController, "Điểm thường xuyên (20%)", isNumber: true),
            _buildInput(_gkController, "Điểm giữa kỳ (20%)", isNumber: true),
            _buildInput(_ckController, "Điểm cuối kỳ (50%)", isNumber: true),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
              onPressed: _tinhDiem,
              child: const Text("TÍNH KẾT QUẢ", style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 30),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.blue),
              ),
              child: Text(
                _ketQua,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blue),
              ),
            )
          ],
        ),
      ),
    );
  }

  // Hàm tạo ô nhập liệu nhanh
  Widget _buildInput(TextEditingController controller, String label, {bool isNumber = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      ),
    );
  }
}