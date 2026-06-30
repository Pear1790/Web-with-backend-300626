import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text(
          'รายละเอียดสินค้า',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- ส่วนหัว Gradient พร้อม ID Badge ---
            _buildHeader(),

            // --- ส่วนรายละเอียดสินค้า ---
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  _buildInfoCard(
                    icon: Icons.inventory_2_outlined,
                    iconColor: Colors.blueAccent,
                    title: 'ชื่อสินค้า',
                    child: Text(
                      product.name.isNotEmpty ? product.name : 'ไม่ระบุชื่อ',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A1A2E),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildInfoCard(
                    icon: Icons.description_outlined,
                    iconColor: Colors.teal,
                    title: 'รายละเอียดสินค้า',
                    child: Text(
                      product.description.isNotEmpty
                          ? product.description
                          : 'ไม่มีรายละเอียด',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[700],
                        height: 1.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _buildInfoCard(
                          icon: Icons.payments_outlined,
                          iconColor: Colors.green[700]!,
                          title: 'ราคา',
                          child: Text(
                            '฿${product.price.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.green[700],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildInfoCard(
                          icon: Icons.warehouse_outlined,
                          iconColor: _getStockColor(),
                          title: 'คงเหลือในคลัง',
                          child: Row(
                            children: [
                              Text(
                                '${product.stock}',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: _getStockColor(),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                'ชิ้น',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // --- แถบสถานะสต็อก ---
                  _buildStockStatusBanner(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ส่วนหัวแสดง ID Badge ด้วย Gradient Background
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blueAccent, Color(0xFF1565C0)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      child: Column(
        children: [
          // ID Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(50),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.4),
                width: 1.5,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.tag, color: Colors.white, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Product ID: ${product.id}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // ชื่อสินค้าแสดงใน Header
          Text(
            product.name.isNotEmpty ? product.name : 'ไม่ระบุชื่อ',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  /// Card ข้อมูลแต่ละส่วน
  Widget _buildInfoCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: iconColor, size: 20),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[500],
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }

  /// แถบสถานะคลังสินค้า
  Widget _buildStockStatusBanner() {
    String statusText;
    Color bgColor;
    IconData statusIcon;

    if (product.stock > 10) {
      statusText = 'สินค้ามีพร้อมจำหน่าย';
      bgColor = Colors.green[50]!;
      statusIcon = Icons.check_circle_outline;
    } else if (product.stock > 0) {
      statusText = 'สินค้าเหลือน้อย - สั่งซื้อเลย!';
      bgColor = Colors.orange[50]!;
      statusIcon = Icons.warning_amber_outlined;
    } else {
      statusText = 'สินค้าหมด';
      bgColor = Colors.red[50]!;
      statusIcon = Icons.cancel_outlined;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _getStockColor().withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(statusIcon, color: _getStockColor(), size: 22),
          const SizedBox(width: 10),
          Text(
            statusText,
            style: TextStyle(
              color: _getStockColor(),
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }

  /// สีตามระดับสต็อก
  Color _getStockColor() {
    if (product.stock > 10) return Colors.green[700]!;
    if (product.stock > 0) return Colors.orange[700]!;
    return Colors.red[700]!;
  }
}
