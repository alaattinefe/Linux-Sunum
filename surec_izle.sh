#!/bin/bash
# ==============================================================================
# GRUP BİLGİLERİ (Grup 3-3 -> Ödev: odev_14)
# S/N | Okul No | Adı Soyadı
# 15 | 25903011 | SEMİH ÇELİKEL
# 16 | 25903014 | RANA BEDRİYE DAĞTEKİN
# 17 | 25904001 | ALAATTİN EFE YURTERİ
# 18 | 25904004 | SÜLEYMAN ESER DİNÇ
# 19 | 25904007 | ERTÜMEN YAYLA
# 20 | 25904010 | EMİRHAN ESENOĞLU
# 21 | 25904016 | MEHMET ENES KAYA
# ==============================================================================
# ==========================================
# Grup Üyeleri:
# (Buraya okul numaraları ve adlar yazılacak)
# ==========================================

# 9. MADDE: Ekrana biçimli bir bölüm başlığı basan fonksiyon
baslik_yaz() {
    echo ""
    echo "=================================================="
    echo ">>> $1"
    echo "=================================================="
}

# --- DİĞER ADIMLARIN ÖRNEK KULLANIMI ---

# 1. Adımdan önce çağrımı:
baslik_yaz "1. Argüman Kontrolü"
# (1. maddenin kodları buraya gelecek)

# 2. Adımdan önce çağrımı:
baslik_yaz "2. Çalışma Dizini Hazırlama"
# (2. maddenin kodları buraya gelecek)

# 3. Adımdan önce çağrımı:
baslik_yaz "3. Süreç Sayısını Bulma"
# (3. maddenin kodları buraya gelecek)

# 4. Adımdan önce çağrımı:
baslik_yaz "4. En Fazla Bellek Kullanan Süreç"
# (4. maddenin kodları buraya gelecek)

# 5. Adımdan önce çağrımı:
baslik_yaz "5. Süreç Listesi Analizi"
# (5. maddenin kodları buraya gelecek)

# 6. Adımdan önce çağrımı:
baslik_yaz "6. Koşullu Durum Değerlendirmesi"
# (6. maddenin kodları buraya gelecek)

# 7. Adımdan önce çağrımı:
baslik_yaz "7. Arşivleme"
# (7. maddenin kodları buraya gelecek)

# 8. Adımdan önce çağrımı:
baslik_yaz "8. İzin Ayarı"
# (8. maddenin kodları buraya gelecek)
# Bölüm başlığına yazdıran fonksiyon
baslik_yaz () {
    echo " "
    echo " ======================================= "
    echo " $1 "
    echo " ======================================= "
}

# ==============================================================================
# GÖREV 1 - ARGÜMAN KONTROLÜ
# ==============================================================================

baslik_yaz "GÖREV 1: Argüman Kontrolü"

# Argüman girilmiş mi kontrol edilir
if [ -z "$1" ]; then
    echo "Hata: Bir dizin yolu belirtilmedi!"
    echo "Kullanım: $0 <dizin_yolu>"
    exit 1
fi

# İlk argüman değişkene atanır
RAPOR_YOLU="$1"

# Dizinin mevcut olup olmadığı kontrol edilir
if [ ! -d "$RAPOR_YOLU" ]; then
    echo "Hata: Belirtilen dizin mevcut değil!"
    exit 1
fi

echo "Argüman kontrolü başarılı."
echo "Hedef dizin: $RAPOR_YOLU"

# ==============================================================================
# GÖREV 2 - ÇALIŞMA DİZİNİ HAZIRLAMA
# ==============================================================================

baslik_yaz "GÖREV 2: Çalışma Dizini Hazırlama"

# Çalışma dizini ayarlama
CALISMA_ALANI="$HOME/surec_rapor"

# Dizinin eski hali varsa silinir
if [ -d "$CALISMA_ALANI" ]; then
    echo "Eski çalışma dizini siliniyor..."
    rm -rf "$CALISMA_ALANI"
fi

# Yeni çalışma dizini oluşturulur
mkdir -p "$CALISMA_ALANI"

echo "Yeni çalışma dizini oluşturuldu:"
echo "$CALISMA_ALANI"

# ==============================================================================
# BİLGİLENDİRME
# ==============================================================================

echo " "
echo "İlk iki görev başarıyla tamamlandı."

# ==============================================================================
# GÖREV 3 - SÜREÇ SAYISINI BULMA
# ==============================================================================

baslik_yaz "GÖREV 3: Süreç Sayısını Bulma"

# ps -e çıkışındaki başlık satırını (tail -n +2 ile) atlayıp,
# toplam süreç sayısını wc -l ile sayıyoruz.
TOPLAM_SUREC=$(ps -e | tail -n +2 | wc -l)

# İstemde belirtilen "Toplam süreç: N" formatını yazdırıyoruz.
echo "Toplam süreç: $TOPLAM_SUREC"

# ==============================================================================
# GÖREV 4 - EN FAZLA BELLEK KULLANAN SÜREÇ (BELLEK CANAVARI)
# ==============================================================================

baslik_yaz "GÖREV 4: En Yüksek Bellek (%MEM) Kullanım Süreci"

# ps aux bellek kullanımına göre (%mem) tersten sıralanıyor (sort -rk 4)
# En üstteki (en çok kullanan) süreç alınıp (head -n 1),
# adı ve yüzdelik değer değişkenlerine atanıyor
BELLEK_CANAVARI=$(ps aux | sort -rk 4 | head -n 1)
SUREC_ADI=$(echo "$BELLEK_CANAVARI" | awk '{print $11}')
BELLEK_YUZDESI=$(echo "$BELLEK_CANAVARI" | awk '{print $4}')

# Bilgiler raporlanıyor
echo "En Fazla Bellek Tüketen Süreç: $SUREC_ADI"
echo "Kullanılan Bellek Yüzdesi: %$BELLEK_YUZDESI"

# ==============================================================================
# GÖREV 5 - SÜREÇ LİSTESİ ANALİZİ
# ==============================================================================

baslik_yaz "GÖREV 5: Süreç Listesi Analizi"

OZET_DOSYASI="$CALISMA_ALANI/surec_ozeti.txt"

# Eski özet dosyası varsa temizle
> "$OZET_DOSYASI"

# Verilen dizindeki tüm .txt dosyalarını tara
for dosya in "$RAPOR_YOLU"/*.txt; do
    # Dizin boşsa hata vermemesi için kontrol
    [ -f "$dosya" ] || continue

    # Dosya içindeki "bash" ifadelerinin sayısını bul
    BASH_SAYISI=$(grep -c "bash" "$dosya")

    # Sonucu özet dosyasına ekle
    echo "$(basename "$dosya"): $BASH_SAYISI bash süreci" >> "$OZET_DOSYASI"
done

# Oluşturulan özet dosyasının çıktısı
echo "Süreç özeti:"
cat "$OZET_DOSYASI"

# ==============================================================================
# GÖREV 6 - KOŞULLU DURUM DEĞERLENDİRMESİ
# ==============================================================================

baslik_yaz "GÖREV 6: Koşullu Durum Değerlendirmesi"

# Görev 3'te tanımlanmış TOPLAM_SUREC değişkeninin kontrolü
# -gt (büyüktür) operatörüyle 200'den büyük mü diye bakılır
if [ "$TOPLAM_SUREC" -gt 200 ]; then
    # Süreç sayısı 200'den büyükse istenen metin yazdırılır
    echo "SİSTEM YÜKÜ: AĞIR"
else
    # Süreç sayısı 200 veya daha azsa istenen metin yazdırılır
    echo "SİSTEM YÜKÜ: HAFİF"
fi

# ==============================================================================
# GÖREV 7 - ARŞİVLEME
# ==============================================================================

baslik_yaz "GÖREV 7: Arşivleme"

# Güncel tarih bilgisi YYYYAAGG formatında atanır
TARIH=$(date +%Y%m%d)

# Arşiv dosyasının adı ve konumu belirlenir
ARSIV_DOSYASI="$CALISMA_ALANI/surec_yedek_$TARIH.tar.gz"

# Kritik Kontrol: İlgili dizinde hiç .txt dosyası var mı bakılır
if ls "$RAPOR_YOLU"/*.txt > /dev/null 2>&1; then
    # .txt dosyaları varsa tar arşivi oluşturulur
    # cd ile arşive mutlak yol yazılması engellenir
    (cd "$RAPOR_YOLU" && tar -czf "$ARSIV_DOSYASI" *.txt)
    echo "Arşivleme işlemi başarıyla tamamlandı."
    echo "Arşiv konumu: $ARSIV_DOSYASI"
else
    # Dizinde hiç .txt dosyası yoksa boş arşiv üretilir
    tar -czf "$ARSIV_DOSYASI" --files-from /dev/null
    echo "Uyarı: Belirtilen dizinde .txt dosyası bulunamadı, boş arşiv oluşturuldu."
fi

# ==============================================================================
# GÖREV 8 - ARŞİV İZİNLERİ
# ==============================================================================

# Arşiv dosyasının izinlerini rw-r--r-- (644) yapar
chmod 644 "$ARSIV_DOSYASI"
