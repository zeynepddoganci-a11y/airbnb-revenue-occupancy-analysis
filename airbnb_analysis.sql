-- Airbnb Occupancy and Pricing Analysis
-- Project: project-1876338e-9416-47f6-86b.Airbnb

-- 1. Data integration and type casting (View)
CREATE OR REPLACE VIEW `project-1876338e-9416-47f6-86b.Airbnb.listing_calendar_view` AS
SELECT
  l.id AS listing_id,
  l.room_type,
  l.host_response_time,
  l.review_scores_value,
  c.date,
  CASE WHEN c.available = TRUE THEN 't' ELSE 'f' END AS available,
  CAST(c.price AS FLOAT64) AS price_clean
FROM
  `project-1876338e-9416-47f6-86b.Airbnb.listing` AS l
INNER JOIN
  `project-1876338e-9416-47f6-86b.Airbnb.calendar` AS c
ON
  CAST(l.id AS STRING) = CAST(c.listing_id AS STRING);


-- 2. Date range and missing value check
SELECT
  COUNT(*) AS toplam_satir,
  COUNT(DISTINCT listing_id) AS ilan_sayisi,
  MIN(date) AS baslangic_tarihi,
  MAX(date) AS bitis_tarihi,
  DATE_DIFF(MAX(date), MIN(date), DAY) + 1 AS takvim_gunu,
  COUNT(DISTINCT date) AS kayitli_gun,
  COUNTIF(price_clean IS NULL) AS bos_fiyat,
  COUNTIF(review_scores_value IS NULL) AS bos_puan,
  COUNTIF(host_response_time IS NULL) AS bos_cevap_suresi
FROM
  `project-1876338e-9416-47f6-86b.Airbnb.listing_calendar_view`;


-- 3. Monthly occupancy rate and average listed price
SELECT
  FORMAT_DATE('%Y-%m', date) AS ay,
  COUNT(*) AS toplam_gun,
  ROUND(COUNTIF(available = 'f') / COUNT(*) * 100, 2) AS doluluk_orani,
  ROUND(AVG(price_clean), 2) AS ort_liste_fiyati
FROM
  `project-1876338e-9416-47f6-86b.Airbnb.listing_calendar_view`
GROUP BY
  ay
ORDER BY
  ay;


-- 4. Monthly total revenue and ADR
SELECT
  FORMAT_DATE('%Y-%m', date) AS ay,
  COUNTIF(available = 'f') AS rezerve_gun,
  ROUND(SUM(CASE WHEN available = 'f' THEN price_clean ELSE 0 END), 2) AS toplam_gelir,
  ROUND(AVG(CASE WHEN available = 'f' THEN price_clean END), 2) AS adr
FROM
  `project-1876338e-9416-47f6-86b.Airbnb.listing_calendar_view`
GROUP BY
  ay
ORDER BY
  ay;


-- 5. Price comparison by availability status
SELECT
  available,
  CASE 
    WHEN available = 'f' THEN 'Dolu'
    WHEN available = 't' THEN 'Musait'
    ELSE 'Bilinmiyor'
  END AS durum,
  COUNT(*) AS gun_sayisi,
  ROUND(AVG(price_clean), 2) AS ort_fiyat,
  APPROX_QUANTILES(price_clean, 2)[OFFSET(1)] AS medyan_fiyat
FROM
  `project-1876338e-9416-47f6-86b.Airbnb.listing_calendar_view`
GROUP BY
  available, durum;


-- 6. Occupancy rate, ADR, and RevPAR by room type
SELECT
  room_type AS oda_turu,
  COUNT(DISTINCT listing_id) AS ilan_sayisi,
  COUNT(*) AS toplam_gun,
  ROUND(COUNTIF(available = 'f') / COUNT(*) * 100, 2) AS doluluk_orani,
  ROUND(AVG(CASE WHEN available = 'f' THEN price_clean END), 2) AS adr,
  ROUND((COUNTIF(available = 'f') / COUNT(*)) * AVG(CASE WHEN available = 'f' THEN price_clean END), 2) AS revpar
FROM
  `project-1876338e-9416-47f6-86b.Airbnb.listing_calendar_view`
GROUP BY
  oda_turu
ORDER BY
  revpar DESC;
