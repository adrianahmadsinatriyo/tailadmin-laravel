FROM registry.adinusa.id/btacademy/httpd:latest

WORKDIR /var/www/html

COPY . .

RUN apt update && apt install -y \
    php \
    php-cli \
    php-mysql \
    php-xml \
    php-mbstring \
    unzip \
    curl \
    npm

RUN curl -sS https://getcomposer.org/installer | php \
    && mv composer.phar /usr/local/bin/composer

RUN composer install

RUN npm install

RUN npm run build

RUN cp .env.example .env

RUN php artisan key:generate

RUN chmod -R 777 storage bootstrap/cache

EXPOSE 8090

CMD php artisan serve --host=0.0.0.0 --port=8090
