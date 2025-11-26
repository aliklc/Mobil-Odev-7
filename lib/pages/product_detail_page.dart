import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

/// Ürün detay sayfası.
class ProductDetailPage extends StatefulWidget {
  final String? productId;

  const ProductDetailPage({super.key, this.productId});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  // API'den çekilen ürün bilgileri
  Map<String, dynamic>? productData;
  bool isLoading = false;
  String? error;

  @override
  void initState() {
    super.initState();
    // Sayfa açıldığında ürün bilgilerini API'den çek (bonus)
    if (widget.productId != null && productData == null && !isLoading) {
      _fetchProductData(widget.productId!);
    }
  }

  // _getProductId metodunu tamamen kaldırdık - artık gerekmiyor

  /// API'den ürün bilgisi çeker
  Future<void> _fetchProductData(String productId) async {
    setState(() {
      isLoading = true;
      error = null;
    });

    try {
      // ID'yi integer'a çevir
      int id = int.tryParse(productId) ?? 1;
      if (id > 100) id = 100; // Max 100 ürün var
      if (id < 1) id = 1;

      debugPrint('API çağrısı yapılıyor: ID=$id');
      
      // DummyJSON API kullanılır
      final response = await http.get(
        Uri.parse('https://dummyjson.com/products/$id'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ).timeout(const Duration(seconds: 10));

      debugPrint('API yanıtı: ${response.statusCode}');
      debugPrint('API içeriği: ${response.body.substring(0, response.body.length > 200 ? 200 : response.body.length)}...');

      if (response.statusCode == 200) {
        setState(() {
          productData = json.decode(response.body);
          isLoading = false;
        });
      } else if (response.statusCode == 404) {
        // 404 durumunda mock data kullanılır
        _useMockData(id);
      } else {
        setState(() {
          error = 'Ürün bulunamadı (HTTP ${response.statusCode})';
          isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('API hatası: $e');
      // Hata durumunda mock data kullanılır
      _useMockData(int.tryParse(productId) ?? 1);
    }
  }

  /// Mock data kullan
  void _useMockData(int id) {
    debugPrint('Mock data kullanılıyor: ID=$id');
    setState(() {
      productData = {
        'id': id,
        'title': 'Örnek Ürün $id',
        'description': 'Bu ürün ID $id için mock (örnek) veridir. API\'ye bağlanılamadığı için yerel veri gösteriliyor.',
        'price': (id * 10.99).toStringAsFixed(2),
      };
      isLoading = false;
      error = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    // ID'yi widget'tan veya yüklenen product data'dan al
    final String? id = widget.productId ?? (productData != null ? productData!['id']?.toString() : null);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ürün Detayı'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Başlık kartı
              Card(
                elevation: 4,
                color: Colors.blue.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.shopping_bag,
                            size: 40,
                            color: Colors.blue.shade700,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Ürün Detay Sayfası',
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall
                                      ?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.blue.shade700,
                                      ),
                                ),
                                const SizedBox(height: 8),
                                if (id != null)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.green,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      'Seçilen Ürün ID: $id',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                  )
                                else
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.red,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: const Text(
                                      'ID Belirtilmedi',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // API'den çekilen veriler (BONUS)
              if (isLoading)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(32.0),
                    child: Column(
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(height: 16),
                        Text('API\'den ürün bilgileri yükleniyor...'),
                      ],
                    ),
                  ),
                )
              else if (error != null)
                Card(
                  color: Colors.red.shade50,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.error, color: Colors.red),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                error!,
                                style: const TextStyle(color: Colors.red),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton.icon(
                          onPressed: () {
                            if (id != null) _fetchProductData(id);
                          },
                          icon: const Icon(Icons.refresh),
                          label: const Text('Tekrar Dene'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else if (productData != null)
                Card(
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.cloud_download,
                                color: Colors.green.shade700),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'API\'den Gelen Bilgiler (BONUS)',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green.shade700,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 24),
                        _buildInfoRow('ID', productData!['id'].toString()),
                        _buildInfoRow('Ürün Adı', productData!['title'] ?? '-'),
                        _buildInfoRow('Açıklama', productData!['description'] ?? '-'),
                        _buildInfoRow('Fiyat', '\$${productData!['price'] ?? '0'}'),
                      ],
                    ),
                  ),
                ),

              const SizedBox(height: 24),

              // Deep link bilgilendirme kartı
              Card(
                color: Colors.amber.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.link, color: Colors.amber.shade700),
                          const SizedBox(width: 8),
                          Text(
                            'Deep Link Bilgisi',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.amber.shade700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Bu sayfaya şu linkle ulaşabilirsiniz:',
                        style: TextStyle(color: Colors.grey.shade700),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.amber.shade200),
                        ),
                        child: SelectableText(
                          'myapp://product/${id ?? "ID"}',
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Icon(Icons.info_outline, 
                              size: 16, 
                              color: Colors.blue.shade700),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Terminal/ADB ile test: adb shell am start -W -a android.intent.action.VIEW -d "myapp://product/$id" com.example.mobil_odev_7',
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey.shade600,
                                fontFamily: 'monospace',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Ana sayfaya dön butonu
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.home),
                  label: const Text('Ana Sayfaya Dön'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    textStyle: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Bilgi satırı widget'ı
  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 15),
            ),
          ),
        ],
      ),
    );
  }
}