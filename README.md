# E-Ticaret Deep Link Uygulaması

Flutter ile geliştirilen, deep link ve modern sayfa yönlendirme özelliklerine sahip örnek e-ticaret uygulaması.

---

## 🚦 Kullanılan Deep Link Yapısı

- Özel `myapp://` şeması ile çalışır.
- Desteklenen formatlar:
  - **Ürün Detay:** `myapp://product/ID` (örn: `myapp://product/42`)
  - **Profil:** `myapp://profile/username` (örn: `myapp://profile/test_user`)
- Android'de intent-filter, iOS'ta URL scheme ile yapılandırılmıştır.
- Hatalı veya eksik linklerde otomatik olarak 404 sayfasına yönlendirme yapılır.

---

## 🧪 Uygulama Test Adımları

### Android

Android cihazda veya emülatörde deep link test etmek için aşağıdaki komutu kullanabilirsiniz ("adb" aracının yolunu kendi sisteminize göre ayarlayın):

```bash
adb shell am start -W -a android.intent.action.VIEW -d "myapp://product/1" com.example.mobil_odev_7
adb shell am start -W -a android.intent.action.VIEW -d "myapp://profile/test_user" com.example.mobil_odev_7
adb shell am start -W -a android.intent.action.VIEW -d "myapp://unknown/path" com.example.mobil_odev_7
```

### iOS

```bash
xcrun simctl openurl booted "myapp://product/5"
xcrun simctl openurl booted "myapp://profile/test_user"
```

---

## ✨ Ekstra Özellikler

- Profil deep link: `myapp://profile/username` ile kullanıcı profili açılır.
- API entegrasyonu: Ürün detayında DummyJSON API'den veri çekilir, hata olursa mock veri gösterilir.
- 404 sayfası: Hatalı veya eksik linklerde özel 404 ekranı ve geçerli link örnekleri sunulur.
- Stream-based dinleme: Uygulama açıkken gelen linkler anında yakalanır.
- Modern route yönetimi: Parametreli ve dinamik sayfa geçişleri, arguments ile veri aktarımı.
- Kod temizliği: Tüm dosyalarda kısa ve anlaşılır açıklamalar, bileşenlere ayrılmış yapı.

---

## 📦 Kullanılan Paketler

- `app_links: ^6.4.1` (deep link desteği)
- `http: ^1.1.0` (API istekleri)

---

## Kısa Özet

- Deep link ile ürün ve profil sayfası açılır.
- Hatalı linklerde 404 ekranı gösterilir.
- API'den ürün verisi çekilir.
- Kodlar modern, açıklamalar sade ve anlaşılır.

