#!/bin/bash
# Script para instalar driver Knup AW162 no Kali Linux
# Execute com: sudo bash instalar_knup_aw162.sh

echo "Atualizando sistema..."
sudo apt update && sudo apt upgrade -y

echo "Instalando dependências..."
sudo apt install -y build-essential dkms git

echo "Clonando repositório do driver Realtek..."
# Para RTL8188EUS
git clone https://github.com/aircrack-ng/rtl8188eus.git /tmp/rtl8188eus

echo "Adicionando ao DKMS..."
sudo dkms add /tmp/rtl8188eus
sudo dkms build 8188eus/1.0
sudo dkms install 8188eus/1.0

echo "Carregando módulo..."
sudo modprobe 8188eu

echo "Driver instalado! Reinicie o sistema para aplicar as alterações."
