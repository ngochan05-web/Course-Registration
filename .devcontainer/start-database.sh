#!/bin/bash

set -e

echo "Đang khởi động MariaDB..."

sudo service mariadb start

sleep 3

echo "Đang kiểm tra và khởi tạo cơ sở dữ liệu..."

sudo mysql < /workspaces/Course-Registration/database/course_registration.sql

echo "MariaDB và course_db đã sẵn sàng."