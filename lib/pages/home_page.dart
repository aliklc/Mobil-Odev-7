import 'package:flutter/material.dart';

  /// Ana sayfa. Ürün listesini ve profil butonunu gösterir.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Örnek ürün listesi
    final productIds = [1, 2, 3, 4, 5, 7, 10, 42, 100];

    return Scaffold(
      appBar: AppBar(
        title: const Text('E-Ticaret Uygulaması'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Bilgilendirme kartı
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.blue.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.info_outline, color: Colors.blue.shade700),
                    const SizedBox(width: 8),
                    Text(
                      'Deep Link Testi',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue.shade700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text(
                  'Ürün detayını görmek için aşağıdaki ürünlere tıklayın veya deep link kullanın:',
                  style: TextStyle(fontSize: 14),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Ornek Deep Link:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'myapp://product/1',
                        style: TextStyle(
                          fontFamily: 'monospace',
                          color: Colors.green,
                        ),
                      ),
                      const Text(
                        'myapp://profile/user123',
                        style: TextStyle(
                          fontFamily: 'monospace',
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Ürün listesi başlığı
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                const Icon(Icons.shopping_bag, color: Colors.blue),
                const SizedBox(width: 8),
                Text(
                  'Ürün Listesi',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
          ),

          // Ürün listesi
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: productIds.length,
              itemBuilder: (context, index) {
                final productId = productIds[index];
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue,
                      child: Text(
                        '$productId',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: Text(
                      'Ürün #$productId',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text('ID: $productId - Detayları görüntüle'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    // Ürüne tıklandığında detay sayfasına git
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        '/product',
                        arguments: productId.toString(),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
      
      // Test için floating action button
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Profil sayfasına git (bonus özellik)
          Navigator.pushNamed(
            context,
            '/profile',
            arguments: 'test_user',
          );
        },
        icon: const Icon(Icons.person),
        label: const Text('Profil'),
        backgroundColor: Colors.green,
      ),
    );
  }
}
