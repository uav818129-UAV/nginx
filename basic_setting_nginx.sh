#!/bin/bash

#Скрипт установки основных настроек сервера и подготовки к развёртыванию

# Обновление пакетов системы
echo "Обновление пакетов"
sudo apt update
# Обновление  системы
sudo apt -y upgrade
# Вывод сетевых настроек
ip a
# Проверка времени и установка часового пояса Europe/Moscow
echo "Проверка времени и установка часового пояса Москва"
sudo timedatectl set-timezone Europe/Moscow
timedatectl
# Проверка и установка имени сервера
sudo hostnamectl set-hostname nginx 
hostnamectl
# Назначение прав и копирование файла сетевых настроек
sudo chmod 600 /home/vboxuser/nginx/01-static-ip.yaml
sudo cp /home/vboxuser/nginx/01-static-ip.yaml /etc/netplan/
ls -l /etc/netplan/01-static-ip.yaml 
