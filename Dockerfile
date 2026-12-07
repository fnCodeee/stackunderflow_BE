# Underflow backend — PHP Native + PDO MySQL, tanpa framework / Composer.
# Deploy di STB2 cyberdeck: PHP-FPM + Nginx, bukan php -S.
# Base image disamakan dengan host dev: PHP 8.5, arm64 (STB).
FROM php:8.5-fpm-alpine

# Ekstensi yang dipakai kode (terverifikasi dari grep code 4 Des 2026):
# - pdo_mysql : config/database.php, 790x pemakaian PDO
# - mbstring  : utils/SkillGuard.php — mb_strlen, mb_substr, mb_strtolower
# - curl      : utils/Realtime.php, Google OAuth, Cloudinary — curl_init/exec
# - opcache   : cache opcode, wajib buat FPM biar tidak parse ulang tiap request
# - openssl   : JWT (utils/JWT.php) — sudah built-in di image php:*-fpm, tapi
#               tetap diverifikasi lewat `php -m` setelah build.
RUN apk add --no-cache \
      libcurl \
      curl-dev \
      oniguruma-dev \
    && docker-php-ext-install pdo_mysql mbstring curl opcache \
    && rm -rf /var/cache/apk/*

WORKDIR /var/www/html

# Salin seluruh kode backend.
# File .env TIDAK ikut masuk image (lihat .dockerignore) — env untuk Docker
# di-mount oleh docker-compose dari .env.docker menjadi .env di dalam container.
COPY . .

# PHP-FPM listen di 9000, HANYA diakses Nginx di network yang sama.
# Jangan expose 9000 ke host. Yang expose ke host itu Nginx di 8000.
EXPOSE 9000

CMD ["php-fpm"]
