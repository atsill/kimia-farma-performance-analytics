# Kimia Farma Performance Analytics (2020–2023)

## 📌 Project Overview
Project ini merupakan bagian dari final project pada program Project-Based Internship Rakamin Academy bersama Kimia Farma.

Tujuan dari project ini adalah untuk menganalisis kinerja bisnis Kimia Farma selama periode 2020–2023 dengan menggunakan pendekatan data analytics end-to-end, mulai dari data processing hingga visualisasi dashboard.


## 🎯 Objectives
Beberapa pertanyaan utama yang ingin dijawab dalam analisis ini:
- Bagaimana tren pendapatan dan profitabilitas dari tahun 2020 hingga 2023?
- Provinsi mana yang memberikan kontribusi terbesar terhadap transaksi dan net sales?
- Bagaimana distribusi profit di seluruh wilayah Indonesia?
- Cabang mana yang memiliki potensi kendala operasional berdasarkan gap antara rating cabang dan rating transaksi?

## 🗂️ Dataset
Data yang digunakan bersumber dari database operasional Kimia Farma di BigQuery
- **kf_final_transaction**: Data transaksi pelanggan (harga, diskon, rating)
- **kf_product**: Informasi produk (nama, harga, kategori)
- **kf_kantor_cabang**: Informasi cabang (lokasi, rating)
- **kf_inventory**: Data ketersediaan stok produk

## ⚙️ Tools & Technologies
- **Google BigQuery** → Data processing & transformation (SQL)
- **Google Looker Studio** → Data visualization & dashboard
- **GitHub** → Repository & documentation

## 🧪 Data Processing
Data diolah menggunakan SQL di BigQuery dengan langkah utama:
- Menggabungkan beberapa tabel menggunakan JOIN
- Menghitung metrik penting seperti:
  - Nett Sales
  - Nett Profit
- Transformasi data untuk menghasilkan tabel analisis yang siap digunakan

## 📊 Dashboard
Dashboard dibuat menggunakan Google Looker Studio untuk memvisualisasikan:
- Tren pendapatan (yearly trend)
- Distribusi transaksi dan net sales per provinsi
- Analisis profit di seluruh wilayah Indonesia
- Identifikasi cabang dengan gap rating

🔗 https://bit.ly/kimiafarma-dashboard

## 🔍 Key Insights
Beberapa insight utama dari analisis:
- Terjadi fluktuasi net sales dengan puncak pada tahun 2022
- Jawa Barat menjadi kontributor terbesar terhadap transaksi dan profit
- Lini bisnis apotek memberikan kontribusi profit tertinggi
- Ditemukan gap antara rating cabang dan rating transaksi pada beberapa cabang

## 💡 Recommendations
Berdasarkan insight yang diperoleh:
- Optimalisasi operasional pada cabang dengan gap rating tinggi
- Ekspansi dan penguatan strategi di wilayah Jawa Barat
- Memperkuat lini bisnis apotek sebagai kontributor utama
- Fokus pada produk dengan margin keuntungan tinggi

## 🚀 About Me
Saya **Atsiilah Thufailah**, lulusan Teknik Informatika (S.Tr.Kom) yang berfokus pada pengolahan data untuk solusi bisnis.

📌 LinkedIn: https://www.linkedin.com/in/atsiilahthufailah/

## ⭐ Closing
Thank you for visit this repo!  
Feel free to explore, give feedback, or connect with me 🚀