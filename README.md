# airbnb-revenue-occupancy-analysis
BigQuery (SQL) ve Looker Studio kullanılarak yapılan Airbnb doluluk, gelir (ADR/RevPAR) ve operasyonel performans analizi.
# Airbnb Doluluk ve Fiyatlandırma Analizi

Airbnb veri seti üzerinde BigQuery (SQL) ile gerçekleştirilen veri hazırlama, temel KPI hesaplamaları ve Looker Studio görselleştirme çalışması.

## Veri ve Kapsam
* **Veri Kaynağı:** `listing` ve `calendar` tabloları `listing_id` üzerinden birleştirilerek 500 benzersiz ilanın günlük takvim verileri analiz edildi.
* **Kullanılan Araçlar:** Google BigQuery (SQL), Looker Studio.
* **Hesaplanan Metrikler:** Doluluk Oranı (Occupancy Rate), Ortalama Günlük Fiyat (ADR) ve Müsait Oda Başına Gelir (RevPAR).

## Temel Sonuçlar
* **Genel Ortalama:** Portföy genelinde doluluk oranı %70, ADR $144.8, RevPAR $96.1 olarak hesaplandı.
* **Oda Türleri:** Entire home/apt kategorisi $100 üzeri RevPAR ile en yüksek birim geliri sağlarken, Shared room kategorisi yüksek doluluğa rağmen düşük gecelik fiyat nedeniyle ~$39 RevPAR seviyesinde kaldı.
* **Cevap Süresi:** Mesajlara birkaç saat içinde dönüş yapan ev sahiplerinin ortalama puanı 4.68–4.70 ve doluluk oranı %68–69 bandındayken, dönüş süresi birkaç güne çıkan ilanlarda puan 4.24'e, doluluk %64'e geriledi.

## Dashboard
* **Canlı Rapor:** [Looker Studio] https://datastudio.google.com/reporting/e3cc2640-29ed-4c9a-aa12-051556bb0667

## Dosyalar
* `airbnb_analysis.sql`: BigQuery view oluşturma ve analiz sorguları.
* `dashboard.png`: Looker Studio rapor ekran görüntüsü.
