#!/bin/bash
# سوال یازدهم: تحلیل مسیریابی
OUTPUT="routing_analysis"

echo "========================================" | tee $OUTPUT
echo "         تحلیل مسیریابی (Routing)" | tee -a $OUTPUT
echo "تاریخ: $(date)" | tee -a $OUTPUT
echo "========================================" | tee -a $OUTPUT

echo -e "\n--- جدول Routing کامل ---" | tee -a $OUTPUT
ip route show table all | tee -a $OUTPUT

echo -e "\n--- جدول Routing ساده‌تر ---" | tee -a $OUTPUT
route -n 2>/dev/null | tee -a $OUTPUT

echo -e "\n--- Traceroute به 8.8.8.8 (تمام hop ها و latency) ---" | tee -a $OUTPUT
traceroute -n 8.8.8.8 | tee -a $OUTPUT

echo -e "\n--- MTR (ترکیب ping + traceroute) به 8.8.8.8 ---" | tee -a $OUTPUT
mtr --report --report-cycles 5 8.8.8.8 2>/dev/null | tee -a $OUTPUT

echo -e "\n========================================" | tee -a $OUTPUT
echo "         Router چیست و چه کاری انجام می‌دهد؟" | tee -a $OUTPUT
echo "========================================" | tee -a $OUTPUT
cat << 'EXPLANATION' | tee -a $OUTPUT

Router (مسیریاب) چیست؟
-----------------------
Router یک دستگاه شبکه (یا نرم‌افزار) است که پکت‌های IP را بین شبکه‌های مختلف هدایت می‌کند.

وظایف اصلی Router:
1. مسیریابی (Routing): بر اساس جدول routing تصمیم می‌گیرد پکت به کجا برود
2. Forwarding: پکت را از یک interface به interface دیگر منتقل می‌کند
3. جداسازی شبکه: شبکه‌های مختلف را از هم جدا می‌کند
4. NAT: آدرس IP داخلی را به خارجی تبدیل می‌کند
5. Firewall: ترافیک را فیلتر می‌کند

نحوه کارکرد:
- وقتی پکتی می‌رسد، Router آدرس IP مقصد را بررسی می‌کند
- در جدول routing دنبال بهترین مسیر می‌گردد (Longest Prefix Match)
- پکت را از اینترفیس مناسب به hop بعدی ارسال می‌کند
- TTL را یک واحد کم می‌کند (برای جلوگیری از loop)

EXPLANATION

echo -e "\nتحلیل routing در فایل $OUTPUT ذخیره شد."
