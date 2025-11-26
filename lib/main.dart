import 'package:flutter/material.dart';
import 'routes/app_routes.dart';
import 'services/deep_link_service.dart';

/// Uygulamanın giriş noktası.
void main() {
  runApp(const MyApp());
}

/// Ana uygulama widget'ı.
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Global navigator key (deep link için)
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();
  
  // Deep link servisi
  late DeepLinkService _deepLinkService;

  @override
  void initState() {
    super.initState();
    // Deep link servisini başlat
    _deepLinkService = DeepLinkService(_navigatorKey);
    _deepLinkService.initialize();
  }

  @override
  void dispose() {
    // Deep link dinlemeyi durdur
    _deepLinkService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Navigator key - Deep link yönlendirmeleri için kullanılır
      navigatorKey: _navigatorKey,
      
      title: 'E-Ticaret Deep Link Uygulaması',
      
      // Tema ayarları
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      
      // İlk açılışta gösterilecek sayfa (HomePage)
      initialRoute: AppRoutes.home,
      
      // Route oluşturucu - Deep link ve normal navigasyon için kullanılır
      onGenerateRoute: AppRoutes.onGenerateRoute,
      
      // Debug banner'ı kaldır
      debugShowCheckedModeBanner: false,
    );
  }
}
