import 'dart:async';
import 'package:flutter/material.dart';
import 'package:app_links/app_links.dart';

/// Deep linkleri dinler ve ilgili sayfaya yönlendirir.
class DeepLinkService {
  // Deep link dinleme
  final AppLinks _appLinks = AppLinks();
  
  // Link stream subscription
  StreamSubscription? _linkSubscription;
  
  // Sayfa yönlendirme için navigator key
  final GlobalKey<NavigatorState> navigatorKey;

  DeepLinkService(this.navigatorKey);

  /// Deep link dinlemeyi başlatır
  Future<void> initialize() async {
    debugPrint('🔗 Deep Link Service başlatılıyor...');
    
    // Uygulama kapalıyken gelen link
    try {
      final initialUri = await _appLinks.getInitialLink();
      if (initialUri != null) {
        debugPrint('✅ İlk link yakalandı: $initialUri');
        debugPrint('   Full URI: ${initialUri.toString()}');
        // Biraz bekle, Navigator hazır olsun
        Future.delayed(const Duration(milliseconds: 800), () {
          _handleDeepLink(initialUri);
        });
      } else {
        debugPrint('ℹ️ İlk link yok, normal açılış');
      }
    } catch (e) {
      debugPrint('❌ İlk link alınırken hata: $e');
    }

    // Uygulama açıkken gelen linkleri dinle
    _linkSubscription = _appLinks.uriLinkStream.listen((Uri uri) {
      debugPrint('✅ Yeni link yakalandı (stream): $uri');
      debugPrint('   Full URI: ${uri.toString()}');
      _handleDeepLink(uri);
    }, onError: (err) {
      debugPrint('❌ Link dinleme hatası: $err');
    });
    
    debugPrint('✅ Deep Link Service hazır');
  }

  /// Deep linki parse edip ilgili sayfaya yönlendirir.
  void _handleDeepLink(Uri uri) {
    debugPrint('');
    debugPrint('═══════════════════════════════════════════');
    debugPrint('📍 Deep Link İŞLENİYOR');
    debugPrint('═══════════════════════════════════════════');
    debugPrint('Full URI: ${uri.toString()}');
    debugPrint('Scheme: "${uri.scheme}"');
    debugPrint('Host: "${uri.host}"');
    debugPrint('Path: "${uri.path}"');
    debugPrint('Path Segments: ${uri.pathSegments}');
    debugPrint('Query: ${uri.query}');
    debugPrint('Fragment: ${uri.fragment}');
    debugPrint('═══════════════════════════════════════════');
    
    // Navigator hazır mı?
    if (navigatorKey.currentState == null) {
      debugPrint('⏳ Navigator henüz hazır değil, 500ms bekleniyor...');
      Future.delayed(const Duration(milliseconds: 500), () {
        _handleDeepLink(uri);
      });
      return;
    }

    debugPrint('✅ Navigator hazır, yönlendirme yapılıyor...');

    // Sadece myapp:// şeması desteklenir
    if (uri.scheme != 'myapp') {
      debugPrint('❌ Geçersiz scheme: "${uri.scheme}" (beklenen: "myapp")');
      _navigateToNotFound();
      return;
    }

    // Host ve path
    final host = uri.host.toLowerCase(); // Küçük harfe çevir
    final pathSegments = uri.pathSegments;

    debugPrint('🔍 Parse Sonucu:');
    debugPrint('   Host: "$host"');
    debugPrint('   Path Segments Count: ${pathSegments.length}');
    for (int i = 0; i < pathSegments.length; i++) {
      debugPrint('   Segment[$i]: "${pathSegments[i]}"');
    }

    // Host boş mu?
    if (host.isEmpty) {
      debugPrint('❌ Host boş!');
      _navigateToNotFound();
      return;
    }

    // Host'a göre yönlendirme
    switch (host) {
      case 'product':
        debugPrint('📦 PRODUCT linki');
        if (pathSegments.isNotEmpty) {
          final productId = pathSegments[0];
          debugPrint('   ✅ Product ID: "$productId"');
          _navigateToProductDetail(productId);
        } else {
          debugPrint('   ❌ Ürün ID eksik (path segments boş)');
          _navigateToNotFound();
        }
        break;

      case 'profile':
        debugPrint('👤 PROFILE linki');
        if (pathSegments.isNotEmpty) {
          final username = pathSegments[0];
          debugPrint('   ✅ Username: "$username"');
          _navigateToProfile(username);
        } else {
          debugPrint('   ❌ Kullanıcı adı eksik (path segments boş)');
          _navigateToNotFound();
        }
        break;

      default:
        debugPrint('❌ Bilinmeyen host: "$host"');
        debugPrint('   Desteklenen hostlar: product, profile');
        _navigateToNotFound();
    }
    
    debugPrint('═══════════════════════════════════════════');
    debugPrint('');
  }

  /// Ürün detay sayfasına yönlendirir
  void _navigateToProductDetail(String productId) {
    debugPrint('➡️  Product detay sayfasına yönlendiriliyor...');
    debugPrint('   Route: /product');
    debugPrint('   Arguments: $productId');
    
    try {
      navigatorKey.currentState?.pushNamed(
        '/product',
        arguments: productId,
      );
      debugPrint('✅ Yönlendirme başarılı!');
    } catch (e) {
      debugPrint('❌ Yönlendirme hatası: $e');
    }
  }

  /// Profil sayfasına yönlendirir
  void _navigateToProfile(String username) {
    debugPrint('➡️  Profile sayfasına yönlendiriliyor...');
    debugPrint('   Route: /profile');
    debugPrint('   Arguments: $username');
    
    try {
      navigatorKey.currentState?.pushNamed(
        '/profile',
        arguments: username,
      );
      debugPrint('✅ Yönlendirme başarılı!');
    } catch (e) {
      debugPrint('❌ Yönlendirme hatası: $e');
    }
  }

  /// 404 sayfasına yönlendirir
  void _navigateToNotFound() {
    debugPrint('➡️  404 sayfasına yönlendiriliyor...');
    
    try {
      navigatorKey.currentState?.pushNamed('/404');
      debugPrint('✅ 404 sayfası gösterildi');
    } catch (e) {
      debugPrint('❌ 404 yönlendirme hatası: $e');
    }
  }

  /// Servisi kapatır
  void dispose() {
    debugPrint('🔗 Deep Link Service kapatılıyor...');
    _linkSubscription?.cancel();
  }
}