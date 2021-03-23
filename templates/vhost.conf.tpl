<VirtualHost *:80>
    ServerName __DOMAIN__
    DocumentRoot /var/www/__NAME__
    ErrorLog ${APACHE_LOG_DIR}/__NAME__-error.log
    CustomLog ${APACHE_LOG_DIR}/__NAME__-access.log combined
    <Directory /var/www/__NAME__>
        AllowOverride All
        Require all granted
    </Directory>
</VirtualHost>
