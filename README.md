# ServisDB – Servis Taşımacılığı Rezervasyon ve Ödeme Yönetim Veritabanı

Bu proje, **Veri Tabanı Yönetim Sistemleri (VTYS)** dersi kapsamında geliştirilmiş, MySQL tabanlı ilişkisel bir veritabanı tasarımıdır. Servis taşımacılığı süreçlerinde müşteri, araç, şoför, hizmet türü, rezervasyon ve ödeme kayıtlarının düzenli ve tutarlı tutulmasını amaçlar.

## Veritabanı Yapısı

Sistem **3NF (Üçüncü Normal Form)** kurallarına uygun **6 ilişkili tablo** üzerine kuruludur:

- **`musteriler`**: Müşteri kayıtları (`bireysel`, `okul`, `firma`).
- **`HizmetTurleri`**: Standart taşıma/transfer hizmet türleri.
- **`Soforler`**: Şoför bilgileri ve ehliyet numaraları.
- **`Araclar`**: Araç plakası, tipi, kapasitesi, ücret bilgileri ve bağlı olduğu şoför (`soforID`).
- **`Rezervasyonlar`**: Sefer tarihleri, güzergâh, kişi sayısı, toplam ücret ve durum bilgileri.
- **`Odemeler`**: Rezervasyonlara bağlı tekil veya parçalı ödeme kayıtları.

## Öne Çıkan Özellikler

- **Veri Bütünlüğü Kısıtları:** `PRIMARY KEY`, `FOREIGN KEY` (`ON UPDATE CASCADE`, `ON DELETE RESTRICT`), `CHECK` ve `UNIQUE` kuralları ile hatalı veya mükerrer veri girişini engeller.
- **İndeksleme:** Rezervasyon ve ödeme tablolarında sorgu performansını destekleyen indeksler tanımlanmıştır.
- **Örnek Veri Seti:** Tabloları test etmek için örnek kayıtlar (`INSERT`) script içinde yer alır.

## Depodaki Dosyalar

- `ServisDB.sql` — Veritabanı, tablolar, kısıtlamalar, indeksler ve örnek veri ekleme sorguları.
- Proje Raporu (`.docx` / `.pdf`) — Tasarım, normalizasyon ve uygulama detaylarını içeren rapor.
- Sunum Dosyası (`.pptx` / `.pdf`) — Proje sunumu.
- EER Diyagramı (`.png` / `.jpg`) — MySQL Workbench üzerinde oluşturulan ilişkisel şema görseli.

## Kurulum ve Çalıştırma

1. MySQL / MySQL Workbench'i açın.
2. `ServisDB.sql` dosyasını açıp tüm komutları çalıştırın.
3. `ServisDB` veritabanı ve örnek verileri otomatik olarak oluşturulacaktır.

## Hazırlayanlar

- **Semra Zülal Kesen**
- **Serkan Sercan Yıldıran**
