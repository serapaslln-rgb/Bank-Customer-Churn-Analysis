# 📊 Banka Müşteri Kayıp (Churn) Analizi ve VIP Kurtarma Stratejisi

Bu proje, **10.000** banka müşterisinin verilerini **Excel, SQL Server ve Power BI** kullanarak uçtan uca analiz etmeyi, müşteri kaybının (Churn) temel kök nedenlerini ortaya çıkarmayı ve yüksek bakiyeli riskli müşteriler için somut bir kurtarma aksiyon planı oluşturmayı amaçlamaktadır.

---

## 🎯 Yönetici Özeti ve Temel Bulgular

* **Genel Tablo:** **10.000** müşteriden **2.038**'i (%20,38) bankadan ayrılmış ve toplam **₺169,08 Milyon** (169.075.543,11 TL) bakiye kaybı yaşanmıştır.
* **Asıl Kök Neden (Şikayet Yönetimi):** Şikayet kaydı bulunan müşterilerin aktiflik durumundan bağımsız olarak **%99,51**'i bankadan ayrılmıştır. Şikayeti olmayanlarda ise kayıp oranı neredeyse sıfırdır (%0,06).
* **Bölgesel Kırılma:** İzmir bölgesindeki kayıp oranı **%32,44** ile Ankara (%16,67) ve İstanbul'un (%16,17) tam iki katı seviyesindedir.
* **Demografik Risk:** Kayıp oranları özellikle **Olgun (46-60)** yaş grubunda (%51,12 — İzmir özelinde %67,33) zirve yapmaktadır.
* **Ürün Bağlılığı:** Kaybedilen müşterilerin **%69,14**'ü yalnızca tek ürün (1 ürün) kullanan müşterilerden oluşmaktadır.
* **Proaktif Risk Tahmini & VIP Kurtarma Planı:** Oluşturulan segmentasyon modeli, gerçekleşen 2.038 kaybın 2.037'sini (**%99,95 isabetle**) önceden "Kritik Risk" olarak yakalamıştır. Henüz kaybedilmemiş ancak şikayet kaydı açmış yüksek bakiyeli **3 VIP müşteri** tespit edilerek **₺490.019,07** tutarındaki bakiyenin acil aramayla kurtarılması hedeflenmiştir.

---

## 📈 Power BI İnteraktif Dashboard

### 1. Yönetici Özeti (Genel Bakış)
![Power BI Yönetici Özeti](powerbi_yonetici_ozeti.png)

### 2. Kurtarılabilir VIP Müşteri Aksiyon Listesi
![Power BI VIP Aksiyon Listesi](powerbi_vip_aksiyon.png)

---

## 📑 Excel Veri Keşfi ve İlk Prototip Dashboard
Ham verinin temizlenmesi, segmentasyon sütunlarının (`Yas_Grubu`, `Bakiye_Segmenti`, `Risk_Durumu`, `Kredi_Skoru_Grubu`) oluşturulması ve ilk pivot analizlerinin yapıldığı keşif ekranı:

![Excel Dashboard](excel_dashboard.png)

---

## 🛠️ Kullanılan Teknolojiler ve Proje Mimarisi

1. **Microsoft Excel (`Customer-Churn-Records_Dashboard.xlsx`):** 10.000 satırlık veride ön temizlik, formüllerle segmentasyon sütunları üretimi ve ilk keşif dashboard tasarımı.
2. **SQL Server (`banka_musteri_analizi.sql`):** Veri temizliği (`DELETE`), `Musteriler` ve `Bolge_Mudurleri` tablolarının ilişkisel birleştirilmesi (`JOIN`), raporlama görünümü (`VIEW`) oluşturma ve KPI/VIP risk sorguları.
3. **Microsoft Power BI (`Banka_Musteri_Kayip_Analizi.pbix`):** DAX ölçüleri (`Toplam Müşteri`, `Kaybedilen Müşteri`, `Kayıp Oranı`, `Kaybedilen Bakiye`) ve karar destek odaklı 2 sayfalık etkileşimli raporlama.

