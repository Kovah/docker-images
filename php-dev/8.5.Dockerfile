FROM composer:2.11.4 AS composer

FROM php:8.5.14-fpm

RUN apt-get install debian-archive-keyring
RUN apt-get update \
    && apt-get install -y git libavif-bin libavif-dev libbrotli-dev libbz2-dev libcurl4-openssl-dev libfreetype6-dev libgmp-dev libicu-dev libjpeg-dev libpng-dev libpq-dev libtidy-dev libwebp-dev libzip-dev mariadb-client postgresql-client pngquant sqlite3 webp-pixbuf-loader \
    && pecl install redis pcov xdebug \
    && docker-php-ext-configure gd --with-freetype --with-jpeg --with-webp --with-avif \
    && docker-php-ext-install -j"$(nproc)" bcmath bz2 calendar exif ftp gettext gd gmp intl pcntl pdo_mysql pdo_pgsql sockets tidy zip \
    && docker-php-ext-enable intl pcntl zip bcmath redis \
    && docker-php-source delete \
    && apt-get autoclean -y \
    && apt-get autoremove -y

COPY ./php-dev/files/php-8.5.ini /usr/local/etc/php/conf.d/docker-fpm.ini

COPY --from=composer /usr/bin/composer /usr/bin/composer

RUN mkdir /app
WORKDIR /app
