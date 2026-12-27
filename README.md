# Banka Müşteri Kayıp (Churn) Analizi ve VIP Kurtarma Çalışması

Bu çalışmada 10.000 banka müşterisinin verilerini Excel, SQL Server ve Power BI kullanarak analiz ettim. Amacım müşterilerin neden bankadan ayrıldığını tespit etmek ve yüksek bakiyeli riskli müşteriler için somut bir arama listesi oluşturmaktı.

---

## Analiz Özeti ve Bulgular

* **Genel Durum:** 10.000 müşteriden 2.038'i (%20,38) bankadan ayrılmış ve toplam 169.075.543 TL (yaklaşık 169,08 Milyon TL) bakiye kaybı oluşmuş.
* **Şikayet Etkisi:** Verideki en belirgin kırılma şikayet kayıtlarında. Şikayeti olan müşterilerin %99,51'i bankayı bırakırken, şikayeti olmayanlarda bu oran %0,06 seviyesinde kalıyor.
* **Bölge ve Yaş Kırılımı:** İzmir bölgesindeki kayıp oranı (%32,44), Ankara (%16,67) ve İstanbul'un (%16,17) iki katına çıkmış durumda. Yaş grubu olarak da en yüksek kayıp %51,12 ile 46-60 yaş aralığında görülüyor.
* **Ürün Sayısı:** Kaybedilen müşterilerin %69,14'ü bankada sadece tek ürün kullanan kişilerden oluşuyor.
* **Risk Tahmini ve VIP Listesi:** Kurduğum risk segmentasyonu kuralı, gerçekleşen 2.038 kaybın 2.037'sini (%99,95) önceden "Kritik Risk" olarak yakaladı. Henüz bankadan ayrılmamış ama şikayeti bulunan yüksek bakiyeli 3 VIP müşteriyi (toplam 490.019 TL bakiye) bölge müdürlerinin acil araması için listeledim.

---

## Power BI Rapor Ekranları

### 1. Yönetici Özeti
![Power BI Yönetici Özeti](powerbi_yonetici_ozeti.png)

### 2. VIP Müşteri Aksiyon Listesi
![Power BI VIP Aksiyon Listesi](powerbi_vip_aksiyon.png)

---

## Excel Keşif ve Ön Analiz Ekranı
Veri temizliği, yeni segment sütunlarının oluşturulması ve ilk pivot analizlerinin yapıldığı çalışma:

![Excel Dashboard](excel_dashboard.png)

---

## Kullanılan Araçlar ve Yapılan İşlemler

* **Excel (`Customer-Churn-Records_Dashboard.xlsx`):** 10.000 satırlık ham verinin düzenlenmesi, formüllerle yaş, bakiye ve risk gruplarının oluşturulması ve ilk özet dashboard tasarımı.
* **SQL Server (`banka_musteri_analizi.sql`):** Hatalı/boş kayıtların temizlenmesi, müşteri ve bölge müdürü tablolarının birleştirilmesi (`JOIN`), raporlama görünümü (`VIEW`) oluşturulması ve KPI sorguları.
* **Power BI (`Banka_Musteri_Kayip_Analizi.pbix`):** DAX ölçülerinin yazılması ve SQL verileriyle birebir uyumlu 2 sayfalık etkileşimli rapor ekranının hazırlanması.

