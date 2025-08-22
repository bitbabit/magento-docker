FROM php:8.4-fpm

# Install system dependencies
RUN apt-get update && apt-get install -y \
    git \
    curl \
    unzip \
    libicu-dev \
    libxml2-dev \
    libxslt1-dev \
    libzip-dev \
    libpng-dev \
    libjpeg-dev \
    libfreetype6-dev \
    libonig-dev \
    libssl-dev \
    libmcrypt-dev \
    libcurl4-openssl-dev \
    pkg-config \
    libedit-dev \
    libsqlite3-dev \
    libpq-dev \
    libjpeg62-turbo-dev \
    && docker-php-ext-configure gd --with-jpeg --with-freetype \
    && docker-php-ext-install \
        bcmath \
        gd \
        intl \
        pdo_mysql \
        soap \
        sockets \
        xsl \
        zip \
        ftp \
    && rm -rf /var/lib/apt/lists/*

# Install Composer globally
RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer

# Configure PHP settings
RUN echo "memory_limit = \${PHP_MEMORY_LIMIT:-2G}" > /usr/local/etc/php/conf.d/magento.ini \
    && echo "max_execution_time = \${PHP_MAX_EXECUTION_TIME:-300}" >> /usr/local/etc/php/conf.d/magento.ini \
    && echo "max_input_vars = \${PHP_MAX_INPUT_VARS:-3000}" >> /usr/local/etc/php/conf.d/magento.ini \
    && echo "realpath_cache_size = \${PHP_REALPATH_CACHE_SIZE:-10M}" >> /usr/local/etc/php/conf.d/magento.ini \
    && echo "realpath_cache_ttl = \${PHP_REALPATH_CACHE_TTL:-7200}" >> /usr/local/etc/php/conf.d/magento.ini

WORKDIR /var/www/html
