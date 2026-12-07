# KentimPOS üretim veritabanı: resmî postgres:18-alpine + derleme anındaki Alpine paket güncellemeleri.
#
# Resmî imaj, Alpine depolarında düzeltmesi çıkmış paketleri (openssl, libxml2, busybox…) bir sonraki yeniden
# derlemesine kadar eski sürümle taşır. Burada derleme anında güncellenir; PostgreSQL'in kendisi resmî imajdaki
# derlemedir (apk paketi değildir), sürüm ve veri uyumu değişmez.
#
# gosu, Go ile derlenmiş tek bir dosyadır; içine gömülü Go çalışma zamanı ve kütüphaneleri (stdlib, moby/sys/user,
# x/sys) güvenlik taramasında bulgu üretir ve Alpine paketi bile yeni Go yamasını geç alır. Onun yerine Alpine'ın
# su-exec'i (C ile yazılmış, aynı söz dizimi: `su-exec kullanıcı komut…`) gosu adıyla konur. Giriş betiği `gosu`
# komutunu yoldan çağırır; /usr/local/bin/gosu → /sbin/su-exec bağlantısı onu karşılar. İmajda Go ikilisi kalmaz.
FROM postgres:18-alpine

RUN apk upgrade --no-cache \
    && apk add --no-cache su-exec \
    && rm -f /usr/local/bin/gosu /usr/bin/gosu \
    && ln -s /sbin/su-exec /usr/local/bin/gosu
