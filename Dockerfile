FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt update && apt install -y \
    apache2 \
    software-properties-common \
    curl \
    unzip \
    git \
    nano

RUN add-apt-repository ppa:ondrej/php -y && \
    apt update && \
    apt install -y \
    php8.1 \
    php8.1-cli \
    php8.1-mysql \
    php8.1-xml \
    php8.1-mbstring \
    php8.1-curl \
    php8.1-zip \
    php8.1-bcmath \
    php8.1-gd \
    libapache2-mod-php8.1 \
    npm

RUN curl -sS https://getcomposer.org/installer | php && \
    mv composer.phar /usr/local/bin/composer

WORKDIR /var/www/html

COPY . .

RUN composer install --ignore-platform-reqs

RUN npm install

RUN npm run build

RUN cp .env.example .env || true

RUN php artisan key:generate

RUN chmod -R 777 storage bootstrap/cache

EXPOSE 8090

CMD ["php", "artisan", "serve", "--host=0.0.0.0", "--port=8090"]
