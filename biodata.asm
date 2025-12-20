section .data
    ; =============================================================
    ; BAGIAN VARIABEL (DATA)
    ; Di sini tempat menyimpan teks dan menghitung panjangnya otomatis
    ; =============================================================

    ; db  = Define Byte (Simpan teks/string)
    ; 10  = Kode ASCII untuk Enter/Baris Baru (\n)
    ; equ = Equation (Rumus matematika konstan)
    ; $   = Posisi memori saat ini
    
    ; 1. Header Garis
    border      db "=============================================", 10
    len_border  equ $ - border  ; Hitung panjang garis otomatis (Posisi sekarang - Posisi awal)

    ; 2. Judul
    title       db "              BIODATA MAHASISWA", 10
    len_title   equ $ - title   ; Hitung panjang judul

    ; 3. Data Diri (Spasi diatur manual agar lurus)
    msg_nama    db "Nama                 : Freeze AD Kaban", 10
    len_nama    equ $ - msg_nama ; Hitung panjang baris nama agar tidak bablas

    msg_nim     db "NIM                  : 0110225124", 10
    len_nim     equ $ - msg_nim

    msg_ttl     db "Tempat,Tgl Lahir     : 01 Agustus 2007", 10
    len_ttl     equ $ - msg_ttl

    msg_prodi   db "Prodi                : Teknik Informatika", 10
    len_prodi   equ $ - msg_prodi

    msg_umur    db "Umur                 : 18 Tahun", 10
    len_umur    equ $ - msg_umur

    msg_alamat  db "Alamat               : Srengseng sawah", 10
    len_alamat  equ $ - msg_alamat

    msg_hobi    db "Hobi                 : Basket, Voli", 10
    len_hobi    equ $ - msg_hobi

section .text
    global _start ; Titik mulai program (mirip 'def main()' di Python)

; =============================================================
; MACRO (FUNGSI SINGKAT)
; Biar gak perlu ngetik 4 baris kode berulang-ulang
; =============================================================
%macro print_string 2   ; Buat fungsi bernama 'print_string' dengan 2 input
    mov rax, 1          ; Kode Syscall 1 = WRITE (Perintah Tulis ke layar)
    mov rdi, 1          ; File Descriptor 1 = STDOUT (Layar Monitor)
    mov rsi, %1         ; Input 1: Ambil alamat teks (misal: msg_nama)
    mov rdx, %2         ; Input 2: Ambil panjang teks (misal: len_nama)
    syscall             ; JALANKAN PERINTAHNYA SEKARANG!
%endmacro

_start:
    ; =============================================================
    ; EKSEKUSI PROGRAM
    ; Panggil fungsi macro satu per satu
    ; =============================================================

    ; Cetak Header
    print_string border, len_border
    print_string title, len_title
    print_string border, len_border

    ; Cetak Isi Biodata
    print_string msg_nama, len_nama    ; Cetak Nama dengan panjang yang pas
    print_string msg_ttl, len_ttl      ; Cetak TTL
    print_string msg_nim, len_nim      ; Cetak NIM
    print_string msg_prodi, len_prodi  ; Cetak Prodi
    print_string msg_umur, len_umur    ; Cetak Umur
    print_string msg_alamat, len_alamat; Cetak Alamat
    print_string msg_hobi, len_hobi    ; Cetak Hobi

    ; Cetak Penutup
    print_string border, len_border

    ; =============================================================
    ; KELUAR PROGRAM (EXIT)
    ; =============================================================
    mov rax, 60         ; Kode Syscall 60 = EXIT (Keluar program)
    xor rdi, rdi        ; Status 0 (Artinya sukses tanpa error)
    syscall             ; Jalankan perintah keluar