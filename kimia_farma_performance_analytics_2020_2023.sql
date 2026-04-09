/* 
  PROJECT: Performance Analytics Kimia Farma 2020-2023 
  GOAL: Membuat tabel analisa untuk dashboard operasional
  AUTHOR: Atsiilah Thufailah
*/

-- 1. Membuat tabel permanen agar dashboard Looker Studio dapat memproses data dengan lebih cepat dan efisien.
CREATE OR REPLACE TABLE `rakamin-kf-analytics-491222.kimia_farma.kf_analisis_performance` AS

/* 
  2. CTE analysis_table: 
  Menggabungkan tabel transaksi, cabang, dan produk untuk mendapatkan dataset awal yang utuh.
  Di tahap ini juga dilakukan penetapan kategori persentase laba berdasarkan harga asli produk.
*/
WITH analysis_table AS (
  SELECT
    -- Identitas Transaksi & Waktu
    kf_trans.transaction_id,
    kf_trans.date,

    -- Informasi Cabang
    kf_branch.branch_id,
    kf_branch.branch_name,
    kf_branch.kota,
    kf_branch.provinsi,
    kf_branch.rating AS rating_cabang, -- Rating Pelanggan untuk cabang

    -- Informasi Pelanggan dan Produk
    kf_trans.customer_name,
    kf_product.product_id,
    kf_product.product_name,
    kf_product.price AS actual_price, -- Harga obat sebelum diskon
    kf_trans.discount_percentage,

    -- Persentase Laba berdasarkan range harga produk
    CASE
      WHEN kf_product.price <= 50000 THEN 0.10
      WHEN kf_product.price > 50000 AND kf_product.price <= 100000 THEN 0.15
      WHEN kf_product.price > 100000 AND kf_product.price <= 300000 THEN 0.20
      WHEN kf_product.price > 300000 AND kf_product.price <= 500000 THEN 0.25
      WHEN kf_product.price > 500000 THEN 0.30
      ELSE 0
    END AS persentase_gross_laba,

    -- Nett Sales: Nilai penjualan setelah diskon
    ROUND((kf_product.price * (1 - kf_trans.discount_percentage)), 2) AS nett_sales,

    -- Rating Transaksi
    kf_trans.rating AS rating_transaksi
  FROM `kimia_farma.kf_final_transaction` AS kf_trans
  INNER JOIN `kimia_farma.kf_kantor_cabang` AS kf_branch
    ON kf_trans.branch_id = kf_branch.branch_id
  INNER JOIN `kimia_farma.kf_product` AS kf_product
    ON kf_trans.product_id = kf_product.product_id
)

-- Menampilkan hasil akhir dengan penambahan kolom nett_profit
SELECT
  transaction_id,
  date,
  branch_id,
  branch_name,
  kota,
  provinsi,
  rating_cabang,
  customer_name,
  product_id,
  product_name,
  actual_price,
  discount_percentage,
  persentase_gross_laba,
  nett_sales,
  -- Perhitungan laba bersih (Nett Profit dikali persentase laba)
  ROUND(nett_sales * persentase_gross_laba, 2) AS nett_profit, 
  rating_transaksi 
FROM analysis_table;


