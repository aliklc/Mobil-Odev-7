import 'package:flutter/material.dart';
import '/pages/home_page.dart';
import '/pages/product_detail_page.dart';
import '/pages/profile_page.dart';
import '/pages/not_found_page.dart';

/// Uygulama route ve deep link yönetimi
class AppRoutes {
  // Route isimleri
  static const String home = '/';
  static const String productDetail = '/product';
  static const String profile = '/profile';
  static const String notFound = '/404';

  /// Tüm route'lar
  static Map<String, WidgetBuilder> getRoutes() {
    return {
      home: (context) => const HomePage(),
      productDetail: (context) => const ProductDetailPage(),
      profile: (context) => const ProfilePage(),
      notFound: (context) => const NotFoundPage(),
    };
  }

  /// Route bulunamazsa veya deep link gelirse ilgili sayfaya yönlendirir.
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    debugPrint('Route talep edildi: ${settings.name}');
    
    // Bilinen route'lar için normal yönlendirme
    switch (settings.name) {
      case home:
        return MaterialPageRoute(
          builder: (context) => const HomePage(),
          settings: settings,
        );
      
      case productDetail:
        // Ürün ID'sini arguments'tan al
        final productId = settings.arguments as String?;
        return MaterialPageRoute(
          builder: (context) => ProductDetailPage(productId: productId),
          settings: settings,
        );
      
      case profile:
        // Kullanıcı adını arguments'tan al
        final username = settings.arguments as String?;
        return MaterialPageRoute(
          builder: (context) => ProfilePage(username: username),
          settings: settings,
        );
      
      case notFound:
        return MaterialPageRoute(
          builder: (context) => const NotFoundPage(),
          settings: settings,
        );
      default:
        // Deep link ile /product/1 gibi bir route geldiyse, path segmentlerini kontrol et
        if (settings.name != null && settings.name!.startsWith('/product/')) {
          final productId = settings.name!.substring('/product/'.length);
          return MaterialPageRoute(
            builder: (context) => ProductDetailPage(productId: productId),
            settings: settings,
          );
        }
        if (settings.name != null && settings.name!.startsWith('/profile/')) {
          final username = settings.name!.substring('/profile/'.length);
          return MaterialPageRoute(
            builder: (context) => ProfilePage(username: username),
            settings: settings,
          );
        }
    }
    // Hiçbir eşleşme yoksa 404 sayfası göster
    return MaterialPageRoute(
      builder: (context) => const NotFoundPage(),
      settings: settings,
    );
  }
}
