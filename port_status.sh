#!/bin/bash
# سوال چهارم: بررسی Port ها
OUTPUT="status_port"

echo "========================================" | tee $OUTPUT
echo "         گزارش وضعیت پورت‌ها" | tee -a $OUTPUT
echo "تاریخ: $(date)" | tee -a $OUTPUT
echo "========================================" | tee -a $OUTPUT

echo -e "\n--- پورت‌های TCP در حال LISTEN ---" | tee -a $OUTPUT
ss -tlnp | tee -a $OUTPUT

echo -e "\n--- Connection های ESTABLISHED فعلی ---" | tee -a $OUTPUT
ss -tnp state established | tee -a $OUTPUT

echo -e "\n--- پروسس‌هایی که روی پورت 80 گوش می‌دهند ---" | tee -a $OUTPUT
ss -tlnp | grep ':80' | tee -a $OUTPUT
sudo lsof -i :80 2>/dev/null | tee -a $OUTPUT

echo -e "\n--- پروسس‌هایی که روی پورت 443 گوش می‌دهند ---" | tee -a $OUTPUT
ss -tlnp | grep ':443' | tee -a $OUTPUT
sudo lsof -i :443 2>/dev/null | tee -a $OUTPUT

echo -e "\nگزارش در فایل $OUTPUT ذخیره شد."
