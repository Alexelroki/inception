#!/bin/bash

DB_PASS=$(cat /run/secrets/db_password)
WP_ADMIN_PASS=$(cat /run/secrets/credentials)

if [ ! -f "/var/www/html/wp-config.php" ]; then
	cd /var/www/html

	wp core download --allow-root

	wp config create --allow-root \
		--dbname="${MYSQL_DATABASE}" \
		--dbuser="${MYSQL_USER}" \
		--dbpass="${DB_PASS}" \
		--dbhost="mariadb:3306"

	wp core install --allow-root \
		--url="https://${DOMAIN_NAME}" \
		--title="${WP_TITLE}" \
		--admin_user="${WP_ADMIN_USER}" \
		--admin_password="${WP_ADMIN_PASS}" \
		--admin_email="${WP_ADMIN_EMAIL}" \
		--skip-email

	wp user create --allow-root \
		"${WP_USER}" "${WP_USER_EMAIL}" \
		--role=author \
		--user_pass="${DB_PASS}"
fi

mkdir -p /run/php
sed -i 's|listen = /run/php/php.*-fpm.sock|listen = 9000|g' /etc/php/*/fpm/pool.d/www.conf

exec php-fpm* -F
