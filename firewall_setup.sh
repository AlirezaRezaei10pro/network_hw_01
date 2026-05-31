#!/bin/bash
# سوال نهم: تنظیم Firewall با UFW
# مشخص کردن IP محلی برای SSH
LOCAL_IP="192.168.1.0/24"   # شبکه محلی - در صورت نیاز تغییر دهید
OUTPUT="firewall_rules.txt"

echo "========================================" | tee $OUTPUT
echo "       تنظیم Firewall با UFW" | tee -a $OUTPUT
echo "تاریخ: $(date)" | tee -a $OUTPUT
echo "========================================" | tee -a $OUTPUT

# ۱. فعال‌سازی UFW
echo -e "\n--- ۱. فعال‌سازی UFW ---" | tee -a $OUTPUT
sudo ufw enable
echo "UFW فعال شد." | tee -a $OUTPUT

# ۲. خط‌مشی پیش‌فرض: block همه ورودی، آزاد همه خروجی
echo -e "\n--- ۲. تنظیم خط‌مشی پیش‌فرض ---" | tee -a $OUTPUT
sudo ufw default deny incoming
sudo ufw default allow outgoing
echo "ورودی: block | خروجی: آزاد" | tee -a $OUTPUT

# ۳. باز کردن SSH فقط از IP محلی
echo -e "\n--- ۳. باز کردن SSH (22) فقط از $LOCAL_IP ---" | tee -a $OUTPUT
sudo ufw allow from "$LOCAL_IP" to any port 22 proto tcp
echo "SSH فقط از $LOCAL_IP مجاز شد." | tee -a $OUTPUT

# ۴. باز کردن HTTP از همه جا
echo -e "\n--- ۴. باز کردن HTTP (80) از همه جا ---" | tee -a $OUTPUT
sudo ufw allow 80/tcp
echo "HTTP از همه جا مجاز شد." | tee -a $OUTPUT

# ۵. باز کردن HTTPS از همه جا
echo -e "\n--- ۵. باز کردن HTTPS (443) از همه جا ---" | tee -a $OUTPUT
sudo ufw allow 443/tcp
echo "HTTPS از همه جا مجاز شد." | tee -a $OUTPUT

# ۶. ذخیره لیست قوانین فعال
echo -e "\n--- ۶. لیست قوانین فعال ---" | tee -a $OUTPUT
sudo ufw status verbose | tee -a $OUTPUT

echo -e "\nقوانین Firewall در فایل $OUTPUT ذخیره شدند."
