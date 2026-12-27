-- 1. RAPORLAMA GÖRÜNÜMÜ (Müşteriler ve Bölge Müdürleri Birleştirme)
CREATE OR ALTER VIEW vw_Musteri_Kayip_Analizi AS
SELECT 
    m.Musteri_ID,
    m.Sehir,
    b.Mudur_Adi AS Bolge_Muduru,
    m.Cinsiyet,
    m.Yas,
    m.Yas_Grubu,
    m.Musteri_Suresi_Yil,
    m.Kredi_Skoru,
    m.Kredi_Skoru_Grubu,
    m.Hesap_Bakiyesi,
    m.Bakiye_Segmenti,
    m.Tahmini_Maas,
    m.Bakiye_Maas_Orani,
    m.Urun_Sayisi,
    m.Kart_Turu,
    m.Kazanilan_Puan,
    m.Memnuniyet_Puani,
    m.Kredi_Karti_Var_Mi,
    m.Aktif_Uye_Mi,
    m.Sikayet_Var_Mi,
    m.Musteri_Kaybi,
    CASE WHEN m.Musteri_Kaybi = 'Evet' THEN 1 ELSE 0 END AS Kayip_Flag,
    CASE WHEN m.Aktif_Uye_Mi = 'Evet' THEN 1 ELSE 0 END AS Aktif_Flag,
    CASE WHEN m.Sikayet_Var_Mi = 'Evet' THEN 1 ELSE 0 END AS Sikayet_Flag
FROM Musteriler m
LEFT JOIN Bolge_Mudurleri b 
    ON m.Sehir = b.Sehir;
GO

-- 2. GENEL YÖNETİCİ ÖZETİ (KPI KARTLARI)
SELECT 
    COUNT(Musteri_ID) AS Toplam_Musteri,
    SUM(Kayip_Flag) AS Kaybedilen_Musteri,
    ROUND(AVG(Kayip_Flag * 100.0), 2) AS Genel_Kayip_Orani_Yuzde,
    SUM(CASE WHEN Kayip_Flag = 1 THEN Hesap_Bakiyesi ELSE 0 END) AS Kaybedilen_Toplam_Bakiye_TL
FROM vw_Musteri_Kayip_Analizi;

-- 3. ŞEHİR VE BÖLGE MÜDÜRÜ BAZLI KAYIP ANALİZİ
SELECT 
    Sehir,
    Bolge_Muduru,
    COUNT(Musteri_ID) AS Musteri_Sayisi,
    SUM(Kayip_Flag) AS Kaybedilen_Musteri,
    ROUND(AVG(Kayip_Flag * 100.0), 2) AS Kayip_Orani_Yuzde,
    SUM(CASE WHEN Kayip_Flag = 1 THEN Hesap_Bakiyesi ELSE 0 END) AS Kaybedilen_Bakiye_TL
FROM vw_Musteri_Kayip_Analizi
GROUP BY Sehir, Bolge_Muduru
ORDER BY Kayip_Orani_Yuzde DESC;

-- 4. ŞİKAYET VE AKTİFLİK DURUMUNA GÖRE KAYIP ANALİZİ
SELECT 
    Sikayet_Var_Mi,
    Aktif_Uye_Mi,
    COUNT(Musteri_ID) AS Musteri_Sayisi,
    SUM(Kayip_Flag) AS Kaybedilen_Musteri,
    ROUND(AVG(Kayip_Flag * 100.0), 2) AS Kayip_Orani_Yuzde
FROM vw_Musteri_Kayip_Analizi
GROUP BY Sikayet_Var_Mi, Aktif_Uye_Mi
ORDER BY Kayip_Orani_Yuzde DESC;

-- 5. BANKA ORTALAMASI (%20) ÜZERİNDE RİSK TAŞIYAN ŞEHİR VE YAŞ GRUPLARI
SELECT 
    Sehir,
    Yas_Grubu,
    COUNT(Musteri_ID) AS Musteri_Sayisi,
    SUM(Kayip_Flag) AS Kaybedilen_Musteri,
    ROUND(AVG(Kayip_Flag * 100.0), 2) AS Kayip_Orani_Yuzde
FROM vw_Musteri_Kayip_Analizi
GROUP BY Sehir, Yas_Grubu
HAVING ROUND(AVG(Kayip_Flag * 100.0), 2) > 20
ORDER BY Kayip_Orani_Yuzde DESC;

-- 6. KURTARILABİLİR YÜKSEK BAKİYELİ (VIP) RİSKLİ MÜŞTERİLER
SELECT TOP 20
    Musteri_ID,
    Sehir,
    Bolge_Muduru,
    Yas,
    Hesap_Bakiyesi,
    Urun_Sayisi,
    Memnuniyet_Puani
FROM vw_Musteri_Kayip_Analizi
WHERE Kayip_Flag = 0 
  AND Sikayet_Flag = 1 
  AND Bakiye_Segmenti = '135.000+ TL (Yüksek)'
ORDER BY Hesap_Bakiyesi DESC;
