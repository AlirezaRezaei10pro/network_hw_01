#!/bin/bash
# تمرین اول: تنظیمات شبکه پایه
OUTPUT="network_info"

echo "========================================" | tee $OUTPUT
echo "         اطلاعات شبکه سیستم" | tee -a $OUTPUT
echo "========================================" | tee -a $OUTPUT

echo -e "\n--- تمام Interface های شبکه ---" | tee -a $OUTPUT
ip link show | tee -a $OUTPUT

echo -e "\n--- IP Address فعلی سیستم ---" | tee -a $OUTPUT
ip addr show | tee -a $OUTPUT

echo -e "\n--- Gateway پیشفرض ---" | tee -a $OUTPUT
ip route | grep default | tee -a $OUTPUT

echo -e "\n--- DNS Server های تنظیم شده ---" | tee -a $OUTPUT
cat /etc/resolv.conf | grep nameserver | tee -a $OUTPUT

echo -e "\nاطلاعات شبکه در فایل $OUTPUT ذخیره شد."
