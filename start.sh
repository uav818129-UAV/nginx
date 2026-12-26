#!/bin/bash

# Скрипт создания ssh ключей и проверки настроек openssh-server
# Проверка статуса ssh сервера
sudo systemctl status ssh
# Добавление сервера в автозагрузку
sudo systemctl enable --now ssh
# Разрешение в файерволе для подключения по ssh
sudo ufw allow ssh
# Генерация ssh ключей
ssh-keygen -t ed25519 -N ''
# Вывод публичного ключа для копирования
echo "Публичный ключ для копирования на GitHub"
cat /home/vboxuser/.ssh/id_ed25519.pub	
# Установка Git и настройка параметров
# Установка
sudo apt install git -y
# Проверка установки
git --version
# Настройка имени для коммитов. Для проекта имя задаю жёстко. В другом случае раскомментировать строки ввода и присвоения имени
#echo "Настройка Git"
#read -p "Введите имя для коммитов:" user_name
#git config --global user.name "$user_name"
git config --global user.name "uav8181"
# Настройка email для коммитов. Для проета email задаю жёстко. В другом случае раскомментировать строки ввода и присвоения email
#read -p "Введите email для коммитов:" user_email
#git config --global user.email "$user_email"
git config --global user.email "uav8181@mail.ru"
# Возвращаем себя в домашнюю директорию, чтобы при клонировании репозитория путь был /home/vboxuser/репозиторий
cd /home/vboxuser
ls -l
exec bash

