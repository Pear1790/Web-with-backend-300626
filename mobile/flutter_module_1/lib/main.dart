import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'models/product.dart';
import 'screens/product_detail_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.blueAccent, useMaterial3: true),
      home: const ProductListScreen(),
    );
  }
}

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  // เก็บข้อมูลสินค้าทั้งหมดเป็น List ของ Product object
  List<Product> _productList = [];
  bool _isLoading = false;
  String _errorMessage = "";

  Future<void> fetchProducts() async {
    setState(() {
      _isLoading = true;
      _errorMessage = "";
    });

    // เปลี่ยน URL เป็น IP สำหรับ Emulator ของคุณ
    final url = Uri.parse('http://10.0.2.2:5000/api/Products');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        // แปลงข้อมูล JSON ที่ได้มา (ซึ่งเป็น List ของ Object)
        final List data = jsonDecode(response.body);

        // อัปเดต State โดยแปลง JSON เป็น Product objects
        setState(() {
          _productList = data.map((json) => Product.fromJson(json)).toList();
          _isLoading = false;
        });
      } else {
        setState(() {
          _errorMessage = "เกิดข้อผิดพลาด: ${response.statusCode}";
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = "ไม่สามารถเชื่อมต่อเครื่องคอมพิวเตอร์ (Localhost) ได้";
        _isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchProducts(); // ให้ดึงข้อมูลทันทีที่เปิดหน้านี้ขึ้นมา
  }

  /// นำทางไปหน้ารายละเอียดสินค้า โดยส่ง Product object ไปด้วย
  void _navigateToDetail(Product product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailScreen(product: product),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Data List จาก Localhost',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blueAccent,
      ),
      // ส่วนแสดงผลบนหน้าจอ (UI)
      body: _isLoading
          ? const Center(child: CircularProgressIndicator()) // แสดงตอนกำลังโหลด
          : _errorMessage.isNotEmpty
          ? Center(
              child: Text(
                _errorMessage,
                style: const TextStyle(color: Colors.red),
              ),
            ) // แสดงตอน Error
          : _productList.isEmpty
          ? const Center(
              child: Text('ไม่มีข้อมูลในระบบ'),
            ) // แสดงตอน List ว่างเปล่า
          : ListView.builder(
              // วนลูปแสดงผล List ข้อมูลทั้งหมด
              itemCount: _productList.length,
              itemBuilder: (context, index) {
                // ดึงข้อมูลแถวปัจจุบัน (index) ออกมาเก็บไว้ในตัวแปร product
                final product = _productList[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  elevation: 2,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blueAccent,
                      child: Text(
                        '${index + 1}',
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text(
                      product.name.isNotEmpty ? product.name : 'ไม่มีข้อความ',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 6.0),
                      child: Text(
                        product.description,
                        style: TextStyle(
                          color: Colors.grey[700],
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                    trailing: const Icon(
                      Icons.chevron_right,
                      color: Colors.blueAccent,
                    ),
                    // เมื่อกดที่ Card จะนำทางไปหน้ารายละเอียด
                    onTap: () => _navigateToDetail(product),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: fetchProducts, // กดเพื่อ Refresh ข้อมูลใหม่
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
