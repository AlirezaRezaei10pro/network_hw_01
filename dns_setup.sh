#!/bin/bash
# سوال دهم: تنظیم DNS داخلی
OUTPUT="dns_config"

echo "========================================" | tee $OUTPUT
echo "       تنظیم و تست DNS داخلی" | tee -a $OUTPUT
echo "تاریخ: $(date)" | tee -a $OUTPUT
echo "========================================" | tee -a $OUTPUT

# ۱. افزودن رکوردها به /etc/hosts
echo -e "\n--- ۱. افزودن رکوردهای محلی به /etc/hosts ---" | tee -a $OUTPUT
echo "192.168.1.10    app.local" | sudo tee -a /etc/hosts
echo "192.168.1.11    db.local" | sudo tee -a /etc/hosts
echo "192.168.1.12    cache.local" | sudo tee -a /etc/hosts
echo "رکوردها اضافه شدند." | tee -a $OUTPUT

# ۲. نمایش محتوای /etc/hosts
echo -e "\n--- محتوای /etc/hosts ---" | tee -a $OUTPUT
cat /etc/hosts | tee -a $OUTPUT

# ۳. تنظیم DNS روی 1.1.1.1 با systemd-resolved
echo -e "\n--- ۲. تنظیم DNS Server به 1.1.1.1 ---" | tee -a $OUTPUT
sudo mkdir -p /etc/systemd/resolved.conf.d/
cat << 'EOF' | sudo tee /etc/systemd/resolved.conf.d/custom_dns.conf
[Resolve]
DNS=1.1.1.1
FallbackDNS=8.8.8.8
EOF
sudo systemctl restart systemd-resolved 2>/dev/null || echo "systemd-resolved restart لازم است."
echo "DNS Server به 1.1.1.1 تنظیم شد." | tee -a $OUTPUT

# ۴. تست DNS
echo -e "\n--- ۳. تست DNS ---" | tee -a $OUTPUT

echo -e "\n  تست ping به app.local:" | tee -a $OUTPUT
ping -c 2 app.local 2>&1 | tee -a $OUTPUT

echo -e "\n  تست nslookup google.com با DNS جدید:" | tee -a $OUTPUT
nslookup google.com 1.1.1.1 2>&1 | tee -a $OUTPUT

echo -e "\n  تست dig google.com:" | tee -a $OUTPUT
dig @1.1.1.1 google.com 2>&1 | tee -a $OUTPUT

echo -e "\nتنظیمات DNS در فایل $OUTPUT ذخیره شدند."
