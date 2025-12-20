nama = "Freeze AD Kaban"
tempat_tanggal_lahir = "01 Agustus 2007"
nim = "0110225124"
prodi = "Teknik Informatika"
umur = "18 Tahun"
alamat = "Srengseng sawah"
hobi = ["Basket","Voli"]

def tampilkan_biodata():
    data = f"""
{"=" * 45}
\t      BIODATA MAHASISWA
{"=" * 45}
Nama\t\t\t: {nama}
Tempat,Tgl Lahir\t: {tempat_tanggal_lahir}
NIM\t\t\t: {nim}
Prodi\t\t\t: {prodi}
Umur\t\t\t: {umur}
Alamat\t\t\t: {alamat}
Hobi\t\t\t: {', '.join(hobi)}
{"=" * 45}
"""

    print(data)

if __name__ == "__main__":
    tampilkan_biodata()