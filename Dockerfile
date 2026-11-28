# ============================================================================
# @file        Dockerfile
# @project     WORDZILLA (Web Component - Đồ Án Cơ Sở)
# @doclogger   - Mục đích: Đóng gói môi trường Apache + PHP 8.2 và bật driver
#                pdo_mysql để chạy trực tiếp web + API lưu điểm trên Docker.
# ============================================================================
FROM php:8.3-apache

# Cài đặt driver kết nối MySQL cho PHP
RUN docker-php-ext-install pdo pdo_mysql

# Copy toàn bộ mã nguồn vào thư mục gốc của Apache trong container
COPY . /var/www/html/

# Cấp quyền đọc/ghi cho Apache (để tự tạo thư mục logs/*.txt bình thường)
RUN chown -R www-data:www-data /var/www/html