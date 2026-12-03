# KentimPOS üretim veritabanı: resmî postgres:18-alpine + derleme anındaki Alpine paket güncellemeleri.
#
# Resmî imaj, Alpine depolarında düzeltmesi çıkmış paketleri (openssl, libxml2, busybox…) bir sonraki yeniden
# derlemesine kadar eski sürümle taşır. Burada derleme anında güncellenir; PostgreSQL'in kendisi resmî imajdaki
# derlemedir (apk paketi değildir), sürüm ve veri uyumu değişmez.
#
# gosu, resmî imajda eski Go ile derlenmiş tek bir dosyadır ve güvenlik taramasında onlarca bulgu üretir; onun yerine
# Alpine'ın paketi (güncel Go ile derlenmiş) konur. Giriş betiği `gosu` komutunu yoldan çağırır; /usr/local/bin'deki
# kopya silinir ki Alpine'ın /usr/bin/gosu'su kullanılsın.
FROM postgres:18-alpine

RUN apk upgrade --no-cache \
    && apk add --no-cache gosu \
    && rm -f /usr/local/bin/gosu
