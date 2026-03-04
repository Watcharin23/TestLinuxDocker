FROM quay.io/centos/centos:stream9
RUN dnf -y install epel-release
RUN dnf -y install php php-fpm httpd
WORKDIR /var/www/html
COPY website/ .
RUN mkdir -p /run/php-fpm
CMD php-fpm -D && httpd -DFOREGROUND
