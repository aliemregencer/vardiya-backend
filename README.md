# Vardiya Yönetim Sistemi — Backend (Rails API)

Basit bir Ruby on Rails API uygulamasıdır; Docker ile containerized şekilde çalışacak şekilde yapılandırılmıştır.

## Gereksinimler

- Docker (Engine) ve docker-compose
- git

## Hızlı başlatma (development)

1. Depoyu klonlayın veya zaten bu klasörde iseniz bu adımı atlayın.

2. Tüm servisleri ayağa kaldırın:

```bash
docker compose up --build
```

3. Yeni bir terminalde veritabanını oluşturun ve migrasyonları çalıştırın:

```bash
docker compose run web rails db:create db:migrate
```

Uygulama tipik olarak http://localhost:3000 üzerinde çalışır (container ve port eşlemelerine bağlıdır).

## Önemli notlar

- `config/master.key` dosyası `.gitignore` içinde bırakıldı; bu dosyayı paylaşıp repoya koymayın.
- Ortam değişkenlerini `.env` veya `.env.*` dosyalarında tutuyorsanız bunlar da `.gitignore` altında.

## GitHub'a yükleme (adım adım)

Aşağıdaki adımlar, projenizi GitHub'a (örnek: `https://github.com/aliemregencer/vardiya-backend.git`) yüklemenize yardımcı olur.

1) (Opsiyonel) Eğer bu dizinde henüz bir git deposu yoksa başlatın:

```bash
git init
```

2) Tüm dosyaları ekleyin ve ilk commit'i yapın:

```bash
git add .
git commit -m "Initial commit"
```

3) Varsayılan dalı `main` yapmak iyi bir uygulamadır (isteğe bağlı):

```bash
git branch -M main
```

4) Uzak (remote) repoyu ekleyin. HTTPS kullanarak:

```bash
git remote add origin https://github.com/aliemregencer/vardiya-backend.git
```

Alternatif olarak SSH kullanıyorsanız:

```bash
git remote add origin git@github.com:aliemregencer/vardiya-backend.git
```

5) İlk push'ı yapın:

```bash
git push -u origin main
```

Eğer remote `origin` zaten tanımlıysa ve URL'yi güncellemek istiyorsanız:

```bash
git remote set-url origin https://github.com/aliemregencer/vardiya-backend.git
```

### Yetkilendirme notları

- HTTPS kullanırken GitHub sizden kullanıcı adı/parola veya (daha güvenli) bir PAT (personal access token) isteyebilir. Token kullanırken parola yerine token girin.
- SSH kullanıyorsanız, yerel makinenizde bir SSH anahtarı oluşturup GitHub hesabınıza eklemiş olmanız gerekir.

### Güvenlik kontrolü

İtmeden önce repoya gizli bilgi (ör. gerçek API anahtarları, production secretlar) koymadığınızdan emin olun. `config/master.key` zaten `.gitignore` içinde olmalı. Ekstra hassas veriler varsa git geçmişinden temizlemek gerekebilir; isterseniz yardımcı olurum.

---

Eğer isterseniz, şimdi sizin için README'ye eklediğim bu adımları çalıştırmanız boyunca yardımcı olabilirim (örneğin remote ekleme ve push sırasında çıkan hatalara bakabilirim).