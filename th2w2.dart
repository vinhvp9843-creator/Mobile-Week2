import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Thực hành 02',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const NumberListScreen(),
    );
  }
}

class NumberListScreen extends StatefulWidget {
  const NumberListScreen({super.key});

  @override
  State<NumberListScreen> createState() => _NumberListScreenState();
}

class _NumberListScreenState extends State<NumberListScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<int> _numbers = [];
  String _errorMessage = '';

  void _generateList() {
    setState(() {
      _errorMessage = '';
      final input = _controller.text.trim();
      final n = int.tryParse(input);

      if (n == null || n <= 0) {
        _errorMessage = 'Dữ liệu bạn nhập không hợp lệ';
        _numbers.clear();
      } else {
        _numbers.clear();
        for (int i = 1; i <= n; i++) {
          _numbers.add(i);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Thực hành 02')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Ô nhập và nút Tạo
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      hintText: 'Nhập vào số lượng',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: _generateList,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Tạo'),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // Thông báo lỗi
            if (_errorMessage.isNotEmpty)
              Text(
                _errorMessage,
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

            // Danh sách các thanh số
            Expanded(
              child: ListView.builder(
                itemCount: _numbers.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Container(
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(
                          30,
                        ), // bo tròn giống trong hình
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        _numbers[index].toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                },
              ),
              S,
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
