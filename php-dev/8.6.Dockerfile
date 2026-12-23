FROM composer:2.11.4 AS composer

FROM ghcr.io/php/pie:1.6.4-bin AS pie

FROM php:8.6.1-fpm

COPY --from=pie /pie /usr/bin/pie

RUN apt-get install debian-archive-keyring
RUN apt-get update \
    && apt-get install -y git libavif-bin libavif-dev libbrotli-dev libbz2-dev libcurl4-openssl-dev libfreetype6-dev libgmp-dev libicu-dev libjpeg-dev libpng-dev libpq-dev libtidy-dev libtool libwebp-dev libzip-dev mariadb-client postgresql-client pngquant sqlite3 unzip webp-pixbuf-loader \
    # TODO: add xdebug and pcov via pie once they support PHP 8.6
    # (xdebug 3.5.3 requires PHP <8.6, pcov 1.0.12 does not compile on 8.6)
    && pie install phpredis/phpredis \
    && docker-php-ext-configure gd --with-freetype --with-jpeg --with-webp --with-avif \
    && docker-php-ext-install -j"$(nproc)" bcmath bz2 calendar exif ftp gettext gd gmp intl pcntl pdo_mysql pdo_pgsql sockets tidy zip \
    && docker-php-ext-enable intl pcntl zip bcmath \
    && rm -rf /root/.pie \
    && docker-php-source delete \
    && apt-get autoclean -y \
    && apt-get autoremove -y

COPY ./php-dev/files/php-8.6.ini /usr/local/etc/php/conf.d/docker-fpm.ini

COPY --from=composer /usr/bin/composer /usr/bin/composer

RUN mkdir /app
WORKDIR /app
