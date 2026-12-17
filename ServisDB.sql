CREATE DATABASE ServisDB;

USE ServisDB;

-- Tablolar
CREATE TABLE musteriler (
    musteriID INT AUTO_INCREMENT PRIMARY KEY,
    adSoyad VARCHAR(50) NOT NULL,
    telefon VARCHAR(15) NOT NULL,
    musteriTipi VARCHAR(20) NOT NULL,
    CONSTRAINT chk_musteri_tipi
      CHECK (musteriTipi IN ('bireysel', 'okul', 'firma'))
);


CREATE TABLE HizmetTurleri (
    turID INT AUTO_INCREMENT PRIMARY KEY,
    turAdi VARCHAR(50) NOT NULL UNIQUE
);


CREATE TABLE Soforler (
    soforID INT AUTO_INCREMENT PRIMARY KEY,
    adSoyad VARCHAR(50) NOT NULL,
    telefon VARCHAR(15) NOT NULL,
    ehliyetNO VARCHAR(20) NOT NULL UNIQUE
);


CREATE TABLE Araclar (
    aracID INT AUTO_INCREMENT PRIMARY KEY,
    plaka VARCHAR(12) NOT NULL UNIQUE,
    aracTipi VARCHAR(20) NOT NULL,
    kapasite INT NOT NULL,
    saatlikUcret DECIMAL(8,2) NOT NULL,
    beklemeUcreti DECIMAL(8,2) NOT NULL,
    soforID INT NOT NULL,
    CONSTRAINT chk_arac_kapasite CHECK (kapasite > 0),
    CONSTRAINT chk_arac_saatlik CHECK (saatlikUcret >= 0),
    CONSTRAINT chk_arac_bekleme CHECK (beklemeUcreti >= 0),
    CONSTRAINT fk_arac_sofor
      FOREIGN KEY (soforID) REFERENCES Soforler(soforID)
      ON UPDATE CASCADE ON DELETE RESTRICT
);


CREATE TABLE Rezervasyonlar (
    rezervasyonID INT AUTO_INCREMENT PRIMARY KEY,
    musteriID INT NOT NULL,
    aracID INT NOT NULL,
    turID INT NOT NULL,
    baslangicTarihi DATETIME NOT NULL,
    bitisTarihi DATETIME NOT NULL,
    kalkisYeri VARCHAR(100) NOT NULL,
    varisYeri VARCHAR(100) NOT NULL,
    kisiSayisi INT NOT NULL,
    toplamUcret DECIMAL(10,2) NOT NULL,
    durum VARCHAR(20) NOT NULL DEFAULT 'Beklemede',
    CONSTRAINT chk_rez_tarih CHECK (bitisTarihi > baslangicTarihi),
    CONSTRAINT chk_rez_kisi CHECK (kisiSayisi > 0),
    CONSTRAINT chk_rez_ucret CHECK (toplamUcret >= 0),
    CONSTRAINT chk_rez_durum
      CHECK (durum IN ('Beklemede', 'Onaylandi', 'Tamamlandi', 'Iptal')),
    CONSTRAINT fk_rez_musteri
      FOREIGN KEY (musteriID) REFERENCES musteriler(musteriID)
      ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_rez_arac
      FOREIGN KEY (aracID) REFERENCES Araclar(aracID)
      ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_rez_hizmet
      FOREIGN KEY (turID) REFERENCES HizmetTurleri(turID)
      ON UPDATE CASCADE ON DELETE RESTRICT
);


CREATE TABLE Odemeler (
    odemeID INT AUTO_INCREMENT PRIMARY KEY,
    rezervasyonID INT NOT NULL,
    odemeTutari DECIMAL(10,2) NOT NULL,
    odemeTarihi DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    odemeYontemi VARCHAR(20) NOT NULL,
    CONSTRAINT chk_odeme_tutar CHECK (odemeTutari > 0),
    CONSTRAINT chk_odeme_yontem
      CHECK (odemeYontemi IN ('Nakit', 'Kredi Karti', 'Havale')),
    CONSTRAINT fk_odeme_rezervasyon
      FOREIGN KEY (rezervasyonID) REFERENCES Rezervasyonlar(rezervasyonID)
      ON UPDATE CASCADE ON DELETE RESTRICT
);

-- Indeksler
CREATE INDEX idx_rez_musteri ON Rezervasyonlar(musteriID);
CREATE INDEX idx_rez_arac_tarih ON Rezervasyonlar(aracID, baslangicTarihi, bitisTarihi);
CREATE INDEX idx_rez_tur ON Rezervasyonlar(turID);
CREATE INDEX idx_odeme_rezervasyon ON Odemeler(rezervasyonID);

-- Veriler
INSERT INTO HizmetTurleri (turID, turAdi) VALUES
(1, 'Okul Gezisi'),
(2, 'Düğün Transferi'),
(3, 'Personel Servisi'),
(4, 'Aile Gezisi'),
(5, 'Havalimanı Transferi'),
(6, 'Sehir Ici Transfer'),
(7, 'Sehirlerarasi Transfer'),
(8, 'Kongre Tasimaciligi'),
(9, 'Fuar Transferi'),
(10, 'Spor Takimi Tasimaciligi'),
(11, 'Otel Transferi'),
(12, 'Turistik Gezi'),
(13, 'Universite Gezisi'),
(14, 'Kurum Gezisi'),
(15, 'Hastane Personel Servisi'),
(16, 'Ozel Etkinlik Transferi'),
(17, 'VIP Transfer'),
(18, 'Alisveris Gezisi'),
(19, 'Mezuniyet Transferi'),
(20, 'Gunluk Tur');


INSERT INTO musteriler (musteriID, adSoyad, telefon, musteriTipi) VALUES
(1, 'İlayda Karagöz', '05321110001', 'okul'),
(2, 'Zeynep Akın', '05321110002', 'okul'),
(3, 'İbrahim Yanar', '02163330002', 'firma'),
(4, 'Yuşa Badem', '02163330003', 'bireysel'),
(5, 'Kemal Çavuşoğlu', '02163330004', 'bireysel'),
(6, 'Çağkan Yazıcı', '05051110001', 'firma'),
(7, 'Mert Ferak', '05051110002', 'okul'),
(8, 'Furkan Türkmenlioğlu', '05051110003', 'okul'),
(9, 'Kerim Ekşi', '05051110004', 'bireysel'),
(10, 'Mehmet Kalkar', '02163330009', 'okul'),
(11, 'Görkem Postal', '02163330010', 'firma'),
(12, 'Mehmet Çay', '02164440010', 'firma'),
(13, 'Arda Akbaba', '02153330015', 'okul'),
(14, 'Kerem Yıldırım', '02143350010', 'okul'),
(15, 'Berkay İstenci', '05053330018', 'okul'),
(16, 'Halil Temel', '05554440010', 'firma'),
(17, 'Selim Durkal', '02163330010', 'bireysel'),
(18, 'Yunus Karahan', '02163350013', 'bireysel'),
(19, 'Efe Bayır', '05003330010', 'okul'),
(20, 'Ayaz Ateş', '02163330050', 'firma'),
(21, 'Muhammet Vardar', '02003330050', 'okul'),
(22, 'Oğuz Saraçoğlu', '02163330050', 'firma'),
(23, 'Egehan Koç', '02163330050', 'firma'),
(24, 'Arda Korkmaz', '02163330050', 'firma'),
(25, 'Bilal Yılmaz', '02163330050', 'firma'),
(26, 'Ahmet Yilmaz', '05321110001', 'bireysel'),
(27, 'Ayse Demir', '05321110002', 'bireysel'),
(28, 'Ataturk Ilkokulu', '02163330003', 'okul'),
(29, 'Mavi Tekstil', '02163330004', 'firma'),
(30, 'Mehmet Kaya', '05321110005', 'bireysel'),
(31, 'Fatma Celik', '05321110006', 'bireysel'),
(32, 'Yildiz Koleji', '02163330007', 'okul'),
(33, 'Gunes Lojistik', '02163330008', 'firma'),
(34, 'Canan Aydin', '05321110009', 'bireysel'),
(35, 'Burak Sahin', '05321110010', 'bireysel'),
(36, 'Sevgi Yildiz', '05321110011', 'bireysel'),
(37, 'Marmara Koleji', '02163330012', 'okul'),
(38, 'Kent Insaat', '02163330013', 'firma'),
(39, 'Emre Arslan', '05321110014', 'bireysel'),
(40, 'Zeynep Koc', '05321110015', 'bireysel'),
(41, 'Cinar Akademi', '02163330016', 'okul'),
(42, 'Doruk Gida', '02163330017', 'firma'),
(43, 'Murat Ozdemir', '05321110018', 'bireysel'),
(44, 'Elif Yavuz', '05321110019', 'bireysel'),
(45, 'Yeni Ufuklar Okulu', '02163330020', 'okul');


INSERT INTO Soforler (soforID, adSoyad, telefon, ehliyetNO) VALUES
(1, 'Hasan Balcı', '05441230001', 'E1001'),
(2, 'Sakın Can', '05441230002', 'E1002'),
(3, 'Pınar Yıldız Ağdemir', '05441230003', 'E1003'),
(4, 'Sercan Yıldıran', '05441230004', 'E1004'),
(5, 'Bülent Öktelik', '05441330005', 'E1005'),
(6, 'Selin Arslan', '05441230006', 'E1006'),
(7, 'Emre Koç', '02421230002', 'E1007'),
(8, 'Burak Tunç', '05441230008', 'E1008'),
(9, 'Deniz Yalçın', '05441230010', 'E1009'),
(10, 'Okan Erdem', '02443330010', 'E1010'),
(11, 'Gamze Polat', '05551230011', 'E1011'),
(12, 'Volkan Güneş', '05491230012', 'E1012'),
(13, 'Tolga Başaran', '05321230013', 'E1013'),
(14, 'Ceren Uysal', '02461230014', 'E1014'),
(15, 'Murat Kılıç', '05441230015', 'E1015'),
(16, 'Aylin Demirci', '05441231116', 'E1016'),
(17, 'Cem Yavuz', '05441330017', 'E1017'),
(18, 'Berna Akgül', '05441230018', 'E1018'),
(19, 'Oğuz Taşkın', '05441230019', 'E1019'),
(20, 'Sevgi Karaca', '05452230020', 'E1020'),
(21, 'Mustafa Sahin', '05441230003', 'E1021'),
(22, 'Ali Demirtas', '05441230004', 'E1022'),
(23, 'Serkan Acar', '05441230005', 'E1023'),
(24, 'Hakan Yilmaz', '05441230006', 'E1024'),
(25, 'Omer Faruk Kaya', '05441230007', 'E1025'),
(26, 'Mert Can', '05441230008', 'E1026'),
(27, 'Cemal Korkmaz', '05441230009', 'E1027'),
(28, 'Tolga Aslan', '05441230010', 'E1028'),
(29, 'Erdem Polat', '05441230011', 'E1029'),
(30, 'Volkan Cetin', '05441230012', 'E1030'),
(31, 'Onur Aydin', '05441230013', 'E1031'),
(32, 'Burak Gunes', '05441230014', 'E1032'),
(33, 'Kadir Kaplan', '05441230015', 'E1033'),
(34, 'Yusuf Arslan', '05441230016', 'E1034'),
(35, 'Umut Sari', '05441230017', 'E1035'),
(36, 'Berkay Tas', '05441230018', 'E1036'),
(37, 'Sinan Eren', '05441230019', 'E1037'),
(38, 'Furkan Aksoy', '05441230020', 'E1038');

-- Araclar
INSERT INTO Araclar (aracID, plaka, aracTipi, kapasite, saatlikUcret, beklemeUcreti, soforID) VALUES
(1, '34 HBL 101', 'otobüs', 46, 2200.00, 3000.00, 1),
(2, '34 SCN 202', 'midibüs', 27, 1500.00, 2000.00, 2),
(3, '34 PYA 303', 'minibüs', 16, 1000.00, 1500.00, 3),
(4, '34 SSY 404', 'minibüs', 16, 1000.00, 1500.00, 4),
(5, '34 BLÖ 505', 'otobüs', 46, 2200.00, 3000.00, 5),
(6, '34 SAR 606', 'otobüs', 46, 2200.00, 3000.00, 6),
(7, '34 EKC 707', 'midibüs', 27, 1500.00, 2000.00, 7),
(8, '34 BTN 808', 'midibüs', 27, 1500.00, 2000.00, 8),
(9, '34 DYL 909', 'midibüs', 27, 1500.00, 2000.00, 9),
(10, '34 OED 110', 'midibüs', 27, 1500.00, 2000.00, 10),
(11, '34 GPL 111', 'otobüs', 46, 2200.00, 2000.00, 11),
(12, '34 VGN 112', 'midibüs', 27, 1500.00, 2000.00, 12),
(13, '34 TBS 113', 'minibüs', 16, 1000.00, 1500.00, 13),
(14, '34 CUY 114', 'minibüs', 16, 1000.00, 1500.00, 14),
(15, '34 MKC 115', 'otobüs', 46, 2000.00, 1500.00, 15),
(16, '34 ADM 116', 'minibüs', 16, 1000.00, 1500.00, 16),
(17, '34 CYV 117', 'minibüs', 16, 2200.00, 1500.00, 17),
(18, '34 BAK 118', 'minibüs', 16, 1000.00, 1500.00, 18),
(19, '34 OTS 119', 'minibüs', 16, 1000.00, 1500.00, 19),
(20, '34 SKR 120', 'otobüs', 46, 1000.00, 1500.00, 20),
(21, '34 ABC 101', 'Minibus', 16, 600.00, 800.00, 1),
(22, '34 ABC 102', 'Midibus', 27, 850.00, 1100.00, 3),
(23, '34 ABC 103', 'Otobus', 46, 1200.00, 1500.00, 21),
(24, '34 ABC 104', 'Minibus', 16, 650.00, 850.00, 22),
(25, '34 ABC 105', 'VIP Minibus', 12, 900.00, 1200.00, 23),
(26, '34 ABC 106', 'Midibus', 25, 800.00, 1050.00, 24),
(27, '34 ABC 107', 'Otobus', 46, 1250.00, 1600.00, 25),
(28, '34 ABC 108', 'Minibus', 17, 620.00, 820.00, 26),
(29, '34 ABC 109', 'Minibus', 16, 630.00, 830.00, 27),
(30, '34 ABC 110', 'Midibus', 29, 880.00, 1150.00, 28),
(31, '34 ABC 111', 'Otobus', 45, 1300.00, 1650.00, 29),
(32, '34 ABC 112', 'VIP Minibus', 10, 950.00, 1250.00, 30),
(33, '34 ABC 113', 'Minibus', 16, 640.00, 840.00, 31),
(34, '34 ABC 114', 'Midibus', 26, 820.00, 1080.00, 32),
(35, '34 ABC 115', 'Otobus', 50, 1350.00, 1700.00, 33),
(36, '34 ABC 116', 'Minibus', 18, 660.00, 870.00, 34),
(37, '34 ABC 117', 'VIP Minibus', 12, 920.00, 1220.00, 35),
(38, '34 ABC 118', 'Midibus', 28, 860.00, 1120.00, 36),
(39, '34 ABC 119', 'Minibus', 16, 610.00, 810.00, 37),
(40, '34 ABC 120', 'Otobus', 48, 1280.00, 1620.00, 38);

-- Rezervasyonlar 
INSERT INTO Rezervasyonlar
(rezervasyonID, musteriID, aracID, turID, baslangicTarihi, bitisTarihi,
 kalkisYeri, varisYeri, kisiSayisi, toplamUcret, durum) VALUES
(1, 2, 5, 1, '2026-10-08 08:00:00', '2026-10-08 17:00:00', 'Okul', 'Polonezköy', 42, 6600.00, 'Tamamlandi'),
(2, 1, 1, 1, '2026-10-15 09:00:00', '2026-10-15 16:00:00', 'Doğuş Üniversitesi', 'Belgrad Ormanı', 40, 4400.00, 'Tamamlandi'),
(3, 4, 3, 4, '2026-10-20 08:00:00', '2026-10-21 18:00:00', 'Kadıköy', 'Şile', 12, 7500.00, 'Tamamlandi'),
(4, 10, 6, 1, '2026-10-22 07:00:00', '2026-10-22 22:00:00', 'Okul', 'Eskişehir', 44, 17600.00, 'Tamamlandi'),
(5, 3, 2, 3, '2026-11-02 07:00:00', '2026-11-02 18:00:00', 'Pendik', 'Gebze', 25, 6000.00, 'Tamamlandi'),
(6, 11, 7, 3, '2026-11-03 06:30:00', '2026-11-03 19:00:00', 'Kadıköy', 'Dilovası', 24, 4500.00, 'Tamamlandi'),
(7, 12, 8, 3, '2026-11-04 07:00:00', '2026-11-04 18:00:00', 'Ümraniye', 'Gebze OSB', 26, 6000.00, 'Tamamlandi'),
(8, 5, 3, 5, '2026-11-07 18:00:00', '2026-11-08 00:30:00', 'Üsküdar', 'İstanbul Havalimanı', 10, 1500.00, 'Tamamlandi'),
(9, 7, 1, 1, '2026-11-10 07:00:00', '2026-11-10 20:00:00', 'Okul', 'Bursa', 45, 13200.00, 'Tamamlandi'),
(10, 4, 4, 2, '2026-11-14 17:00:00', '2026-11-14 23:30:00', 'Maltepe', 'Çekmeköy', 14, 1000.00, 'Tamamlandi'),
(11, 9, 13, 5, '2026-11-15 17:30:00', '2026-11-16 00:00:00', 'Üsküdar', 'Sabiha Gökçen Havalimanı', 15, 1500.00, 'Tamamlandi'),
(12, 13, 9, 1, '2026-11-18 08:30:00', '2026-11-18 16:30:00', 'Okul', 'Şile', 25, 4500.00, 'Tamamlandi'),
(13, 1, 2, 4, '2026-11-21 08:00:00', '2026-11-22 17:00:00', 'Kartal', 'Abant', 20, 14000.00, 'Tamamlandi'),
(14, 18, 13, 2, '2026-11-22 18:00:00', '2026-11-23 01:00:00', 'Bakırköy', 'Beylikdüzü', 12, 2000.00, 'Tamamlandi'),
(15, 16, 14, 3, '2026-11-24 07:00:00', '2026-11-24 18:00:00', 'Pendik', 'Tuzla Tersaneler', 16, 2000.00, 'Tamamlandi'),
(16, 14, 10, 1, '2026-11-25 08:00:00', '2026-11-25 17:00:00', 'Okul', 'İzmit', 27, 4500.00, 'Tamamlandi'),
(17, 17, 12, 4, '2026-11-28 07:00:00', '2026-11-29 19:00:00', 'Maltepe', 'Uludağ', 22, 14000.00, 'Tamamlandi'),
(18, 6, 1, 3, '2026-12-01 06:30:00', '2026-12-01 19:00:00', 'Ataşehir', 'Tuzla', 40, 6600.00, 'Tamamlandi'),
(19, 8, 2, 1, '2026-12-05 08:00:00', '2026-12-05 18:00:00', 'Okul', 'Sapanca', 25, 7500.00, 'Tamamlandi'),
(20, 15, 5, 1, '2026-12-08 09:00:00', '2026-12-08 15:00:00', 'Okul', 'Rahmi Koç Müzesi', 45, 3300.00, 'Tamamlandi'),
(21, 22, 14, 5, '2026-12-09 07:00:00', '2026-12-09 18:00:00', 'Kadıköy', 'İstanbul Havalimanı', 14, 2000.00, 'Iptal'),
(22, 19, 6, 1, '2026-12-10 06:00:00', '2026-12-11 20:00:00', 'Okul', 'Çanakkale', 40, 22800.00, 'Onaylandi'),
(23, 4, 4, 4, '2026-12-12 09:00:00', '2026-12-12 19:00:00', 'Kadıköy', 'Polonezköy', 8, 2000.00, 'Iptal'),
(24, 20, 7, 5, '2026-12-14 07:00:00', '2026-12-14 18:00:00', 'Pendik', 'Sabiha Gökçen Havalimanı', 25, 6000.00, 'Onaylandi'),
(25, 21, 8, 1, '2026-12-16 08:00:00', '2026-12-16 18:00:00', 'Okul', 'Yalova', 20, 6000.00, 'Onaylandi'),
(26, 26, 21, 1, '2026-12-10 08:00:00', '2026-12-10 14:00:00', 'Kadikoy', 'Polonezkoy', 12, 4400.00, 'Onaylandi'),
(27, 28, 22, 1, '2026-12-11 07:30:00', '2026-12-11 16:30:00', 'Uskudar', 'Bursa', 24, 7500.00, 'Onaylandi'),
(28, 27, 24, 4, '2026-12-12 10:00:00', '2026-12-12 12:00:00', 'Atasehir', 'Sile', 8, 1500.00, 'Tamamlandi'),
(29, 29, 26, 3, '2026-12-13 06:00:00', '2026-12-13 14:00:00', 'Kartal', 'Gebze', 22, 6000.00, 'Onaylandi'),
(30, 32, 27, 1, '2026-12-14 07:00:00', '2026-12-14 19:00:00', 'Maltepe', 'Eskisehir', 40, 13200.00, 'Onaylandi'),
(31, 30, 28, 2, '2026-12-15 17:00:00', '2026-12-15 20:00:00', 'Besiktas', 'Beykoz', 10, 1000.00, 'Tamamlandi'),
(32, 31, 25, 4, '2026-12-16 09:00:00', '2026-12-16 17:00:00', 'Bakirkoy', 'Sapanca', 9, 14000.00, 'Onaylandi'),
(33, 33, 30, 3, '2026-12-17 06:00:00', '2026-12-17 14:00:00', 'Avcilar', 'Silivri', 27, 6600.00, 'Onaylandi'),
(34, 34, 29, 6, '2026-12-18 11:00:00', '2026-12-18 16:00:00', 'Kadikoy', 'Istanbul Havalimani', 6, 7500.00, 'Beklemede'),
(35, 35, 23, 7, '2026-12-19 05:00:00', '2026-12-19 10:00:00', 'Pendik', 'Tekirdag', 30, 2000.00, 'Beklemede'),
(36, 36, 31, 8, '2026-12-20 08:00:00', '2026-12-20 15:00:00', 'Sisli', 'Tuyap Fuar Merkezi', 35, 9100.00, 'Onaylandi'),
(37, 37, 32, 13, '2026-12-21 07:00:00', '2026-12-21 13:00:00', 'Bakirkoy', 'Universite Kampusu', 9, 5700.00, 'Onaylandi'),
(38, 38, 33, 3, '2026-12-22 06:30:00', '2026-12-22 15:30:00', 'Umraniye', 'Gebze', 14, 6200.00, 'Tamamlandi'),
(39, 39, 34, 4, '2026-12-23 09:00:00', '2026-12-23 18:00:00', 'Kadikoy', 'Agva', 20, 8200.00, 'Beklemede'),
(40, 40, 35, 10, '2026-12-24 06:00:00', '2026-12-24 20:00:00', 'Esenler', 'Canakkale', 44, 15500.00, 'Onaylandi'),
(41, 41, 36, 1, '2026-12-25 08:00:00', '2026-12-25 16:00:00', 'Maltepe', 'Sultanahmet', 16, 5280.00, 'Onaylandi'),
(42, 42, 37, 17, '2026-12-26 12:00:00', '2026-12-26 18:00:00', 'Levent', 'Istanbul Havalimani', 8, 5520.00, 'Beklemede'),
(43, 43, 38, 7, '2026-12-27 05:00:00', '2026-12-27 17:00:00', 'Kartal', 'Bolu', 26, 10320.00, 'Onaylandi'),
(44, 44, 39, 18, '2026-12-28 10:00:00', '2026-12-28 16:00:00', 'Atasehir', 'Viaport', 11, 3660.00, 'Tamamlandi'),
(45, 45, 40, 19, '2026-12-29 07:00:00', '2026-12-29 18:00:00', 'Uskudar', 'Istanbul Kongre Merkezi', 42, 14080.00, 'Beklemede');

-- Odemeler 
INSERT INTO Odemeler
(odemeID, rezervasyonID, odemeTutari, odemeTarihi, odemeYontemi) VALUES
(1, 1, 6600.00, '2026-10-03 00:00:00', 'Kredi Karti'),
(2, 2, 4400.00, '2026-10-10 00:00:00', 'Kredi Karti'),
(3, 3, 7500.00, '2026-10-21 00:00:00', 'Nakit'),
(4, 4, 17600.00, '2026-10-22 00:00:00', 'Kredi Karti'),
(5, 6, 4500.00, '2026-10-30 00:00:00', 'Kredi Karti'),
(6, 5, 6000.00, '2026-11-01 00:00:00', 'Kredi Karti'),
(7, 7, 6000.00, '2026-11-04 00:00:00', 'Nakit'),
(8, 8, 1500.00, '2026-11-07 00:00:00', 'Nakit'),
(9, 9, 13200.00, '2026-11-10 00:00:00', 'Nakit'),
(10, 10, 1000.00, '2026-11-13 00:00:00', 'Nakit'),
(11, 12, 4500.00, '2026-11-14 00:00:00', 'Kredi Karti'),
(12, 11, 1500.00, '2026-11-15 00:00:00', 'Kredi Karti'),
(13, 13, 7000.00, '2026-11-18 00:00:00', 'Kredi Karti'),
(14, 16, 4500.00, '2026-11-21 00:00:00', 'Kredi Karti'),
(15, 14, 2000.00, '2026-11-22 00:00:00', 'Kredi Karti'),
(16, 15, 2000.00, '2026-11-23 00:00:00', 'Kredi Karti'),
(17, 18, 6600.00, '2026-11-28 00:00:00', 'Kredi Karti'),
(18, 17, 14000.00, '2026-11-29 00:00:00', 'Nakit'),
(19, 19, 7500.00, '2026-12-01 00:00:00', 'Kredi Karti'),
(20, 20, 3300.00, '2026-12-01 00:00:00', 'Kredi Karti'),
(21, 22, 22800.00, '2026-12-01 00:00:00', 'Kredi Karti'),
(22, 24, 6000.00, '2026-12-01 00:00:00', 'Nakit'),
(23, 25, 6000.00, '2026-12-01 00:00:00', 'Kredi Karti'),
(24, 26, 4400.00, '2026-12-09 12:00:00', 'Havale'),
(25, 27, 5000.00, '2026-12-09 13:00:00', 'Kredi Karti'),
(26, 27, 2500.00, '2026-12-10 10:00:00', 'Havale'),
(27, 28, 1500.00, '2026-12-12 09:00:00', 'Nakit'),
(28, 29, 3000.00, '2026-12-11 14:00:00', 'Havale'),
(29, 29, 3000.00, '2026-12-12 14:00:00', 'Kredi Karti'),
(30, 30, 13200.00, '2026-12-13 15:00:00', 'Havale'),
(31, 31, 1000.00, '2026-12-15 16:00:00', 'Nakit'),
(32, 32, 7000.00, '2026-12-15 11:00:00', 'Kredi Karti'),
(33, 33, 3000.00, '2026-12-16 12:00:00', 'Havale'),
(34, 33, 1600.00, '2026-12-17 09:00:00', 'Nakit'),
(35, 34, 2500.00, '2026-12-17 12:00:00', 'Kredi Karti'),
(36, 35, 1000.00, '2026-12-18 12:00:00', 'Havale'),
(37, 36, 9100.00, '2026-12-19 10:00:00', 'Havale'),
(38, 37, 2700.00, '2026-12-20 12:00:00', 'Nakit'),
(39, 38, 6200.00, '2026-12-21 15:00:00', 'Kredi Karti'),
(40, 39, 3000.00, '2026-12-22 11:00:00', 'Havale'),
(41, 40, 8000.00, '2026-12-23 13:00:00', 'Kredi Karti'),
(42, 41, 5280.00, '2026-12-24 10:00:00', 'Havale'),
(43, 42, 2000.00, '2026-12-25 16:00:00', 'Nakit');

