# Underflow backend — PHP Native + PDO MySQL, tanpa framework / Composer.
#
# Arsitektur Docker (P0 hardening):
#   nginx (service terpisah, satu-satunya port ter-publish, loopback saja)
#     -> php-fpm (image ini, port 9000 hanya di network internal compose)
#   media-cleaner + ai-worker memakai image yang sama lewat PHP CLI.
#
# Dev lokal TIDAK berubah: tetap `php -S 127.0.0.1:8000 -t public`.
#
# Base image dipin digest (bukan tag melayang) supaya build selalu
# menghasilkan isi yang sama. Digest di bawah adalah manifest
# linux/amd64 untuk php:8.5-fpm-alpine (PHP 8.5.13), diverifikasi dari
# Docker Hub 2026-12-13. Update digest secara sadar, mis. dengan
# `docker buildx imagetools inspect php:8.5-fpm-alpine`, lalu uji build.
# Catatan: pin manifest amd64 berarti build di arsitektur lain (arm64)
# akan gagal — ganti digest bila server pindah arsitektur.
ARG PHP_IMAGE=php:8.5-fpm-alpine@sha256:2ad0a33c2acba6bdb415c4fe8bd4d81f967a1dff1ab96ea1a42f7a8831e09941

# ── Stage 1: compile ekstensi ─────────────────────────────────────────────
# Compiler hanya hidup di stage ini; image runtime tidak membawanya.
# Ekstensi yang dibutuhkan kode:
# - pdo_mysql : koneksi database (config/database.php), belum ada di base
# - curl, mbstring, openssl, sodium, opcache: sudah termasuk di base image
FROM ${PHP_IMAGE} AS ext-builder
RUN apk add --no-cache --virtual .build-deps $PHPIZE_DEPS \
    && docker-php-ext-install -j"$(nproc)" pdo_mysql \
    && apk del --no-network .build-deps

# ── Stage 2: runtime ──────────────────────────────────────────────────────
FROM ${PHP_IMAGE} AS runtime

COPY --from=ext-builder /usr/local/lib/php/extensions/ /usr/local/lib/php/extensions/
COPY --from=ext-builder /usr/local/etc/php/conf.d/docker-php-ext-pdo_mysql.ini /usr/local/etc/php/conf.d/

# Konfigurasi PHP + pool FPM versi kita (lihat docker/).
COPY docker/php.ini /usr/local/etc/php/conf.d/zz-underflow.ini
COPY docker/www.conf /usr/local/etc/php-fpm.d/www.conf

WORKDIR /var/www/html

# Runtime-only copy: hanya direktori yang benar-benar dibaca aplikasi.
# Sengaja TIDAK ikut: tests/, docs/, database/ (schema + migrations adalah
# urusan deploy dari host, bukan dari container aplikasi), schema.*.sql,
# scripts/test-*.php, .env*, .git, log, dan backup apa pun.
# .dockerignore juga deny-by-default sebagai lapis kedua.
# File dimiliki root (read-only untuk www-data): proses aplikasi tidak
# bisa mengubah kodenya sendiri.
COPY public ./public
COPY config ./config
COPY controllers ./controllers
COPY models ./models
COPY services ./services
COPY middlewares ./middlewares
COPY utils ./utils
COPY constants ./constants
COPY routes ./routes
COPY mcp ./mcp
# Dua script CLI yang memang dijalankan di produksi:
# - cleanup_orphan_media.php : service media-cleaner
# - ai_moderator_worker.php  : di-spawn AiModerationService + service
#   ai-worker (sapu berkala) di compose
COPY scripts/cleanup_orphan_media.php scripts/ai_moderator_worker.php ./scripts/

# Master php-fpm jalan sebagai www-data (uid 82), bukan root.
# Port 9000 tidak pernah di-publish ke host; hanya nginx di network
# internal compose yang boleh menjangkaunya.
USER www-data
EXPOSE 9000
CMD ["php-fpm"]
