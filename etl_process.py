import pandas as pd
from sqlalchemy import create_engine

print("Script sedang berjalan...") # Tambahkan ini untuk tes

# 1. SETTING KONEKSI KE MYSQL
# Format: mysql+pymysql://user:password@host/nama_database
password = 'Afif.Z_1321/08' 
engine = create_engine(f'mysql+pymysql://root:{password}@localhost/olist_db')

def load_to_mysql(file_name, table_name):
    print(f"Sedang memproses {file_name}...")
    
    # Extract: Membaca file CSV
    df = pd.read_csv(file_name)
    
    # Transform: Pembersihan sederhana (opsional, bisa ditambah sesuai kebutuhan)
    # Contoh: Menghapus duplikat
    df = df.drop_duplicates()
    
    # Load: Mengirim data ke MySQL
    # if_exists='append' artinya data ditambahkan ke tabel yang sudah ada
    df.to_sql(table_name, con=engine, if_exists='append', index=False)
    print(f"Berhasil memasukkan data ke tabel: {table_name}")

# 2. MENJALANKAN PROSES UNTUK SEMUA FILE
# Ubah bagian bawah script kamu menjadi seperti ini:
try:
    load_to_mysql('Raw_Data/olist_customers_dataset.csv', 'customers')
    load_to_mysql('Raw_Data/olist_products_dataset.csv', 'products')
    load_to_mysql('Raw_Data/olist_orders_dataset.csv', 'orders')
    load_to_mysql('Raw_Data/olist_order_items_dataset.csv', 'order_items')
    print("\n--- SEMUA DATA BERHASIL DIMUAT ---")
except Exception as e:
    print(f"\nTerjadi kesalahan: {e}")