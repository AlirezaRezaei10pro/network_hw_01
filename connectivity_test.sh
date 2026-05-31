#!/bin/bash
# تمرین سوم: تست اتصال شبکه
OUTPUT="connectivity_report"

echo "========================================" | tee $OUTPUT
echo "         گزارش تست اتصال شبکه" | tee -a $OUTPUT
echo "تاریخ: $(date)" | tee -a $OUTPUT
echo "========================================" | tee -a $OUTPUT

echo -e "\n--- پینگ به 8.8.8.8 (5 بسته) ---" | tee -a $OUTPUT
ping -c 5 8.8.8.8 | tee -a $OUTPUT

echo -e "\n--- پینگ به google.com (5 بسته) ---" | tee -a $OUTPUT
ping -c 5 google.com | tee -a $OUTPUT

echo -e "\n--- تست DNS Resolution برای github.com ---" | tee -a $OUTPUT
nslookup github.com | tee -a $OUTPUT

echo -e "\nگزارش در فایل $OUTPUT ذخیره شد."
