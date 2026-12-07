# kentimpos-postgres

KentimPOS üretim veritabanının Docker imajı: resmî `postgres:18-alpine`, üzerine derleme anındaki Alpine paket güncellemeleri.

## Neden

Resmî imaj, Alpine depolarında düzeltmesi çıkmış paketleri (openssl, libxml2, busybox…) bir sonraki yeniden derlemesine kadar eski sürümle taşır; güvenlik taraması bu yüzden düzeltilebilir bulgular gösterir. PostgreSQL'in kendisi değişmez: resmî imajdaki derlemedir, sürüm ve veri uyumu aynıdır.

`gosu` Go ile derlenmiş tek dosyadır ve gömülü Go kütüphaneleri yüzünden bulgu üretir (Alpine paketi bile); yerine Go içermeyen `su-exec` (aynı söz dizimi) `gosu` adıyla konur, imajda Go ikilisi kalmaz.

## Yeniden derleme

1. Bu depoda **Actions → Postgres imajı → Run workflow**.
2. Coolify'da `kentimpos-db` → **Restart** (yeni imaj o zaman devreye girer; yaklaşık 10 saniye kesinti).

Zamanlanmış çalışmaz. Güvenlik taramasında düzeltilebilir bulgu çıkınca çalıştırılır.

## Kullanım

Coolify'da veritabanının imaj adı: `ghcr.io/<hesap>/kentimpos-postgres:18-alpine`

`18-alpine` etiketi her derlemede yenilenir; `18-alpine-<çalışma no>` etiketleri önceki kopyaları saklar.
