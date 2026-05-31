#!/bin/bash
# سوال سیزدهم: تست عملکرد شبکه
OUTPUT="performance_report.txt"
TARGET_HOST=${1:-"8.8.8.8"}

echo "========================================" | tee $OUTPUT
echo "       گزارش عملکرد شبکه" | tee -a $OUTPUT
echo "هدف: $TARGET_HOST" | tee -a $OUTPUT
echo "تاریخ: $(date)" | tee -a $OUTPUT
echo "========================================" | tee -a $OUTPUT

# ۱. تست Latency و Packet Loss با ping
echo -e "\n--- ۱. تست Latency و Packet Loss (100 پکت) ---" | tee -a $OUTPUT
ping -c 100 -q "$TARGET_HOST" 2>&1 | tee -a $OUTPUT

# استخراج آمار
echo -e "\n--- آمار خلاصه Latency ---" | tee -a $OUTPUT
ping -c 20 "$TARGET_HOST" 2>&1 | tail -2 | tee -a $OUTPUT

# ۲. تست Jitter با ping
echo -e "\n--- ۲. تست Jitter (نوسان تاخیر) ---" | tee -a $OUTPUT
echo "محاسبه Jitter از تفاوت زمان‌های رفت‌وبرگشت:" | tee -a $OUTPUT
ping -c 20 "$TARGET_HOST" 2>&1 | grep "icmp_seq" | \
    awk -F'time=' '{print $2}' | awk '{print $1}' | \
    awk 'NR>1{diff=$1-prev; if(diff<0)diff=-diff; sum+=diff; count++} {prev=$1} END{if(count>0) printf "میانگین Jitter: %.2f ms\n", sum/count}' | tee -a $OUTPUT

# ۳. تست Bandwidth با iperf3 (اگر نصب باشد)
echo -e "\n--- ۳. تست Bandwidth با iperf3 ---" | tee -a $OUTPUT
if command -v iperf3 &>/dev/null; then
    # تست به iperf3 public server
    echo "تست Bandwidth به iperf3 server (iperf.he.net):" | tee -a $OUTPUT
    iperf3 -c iperf.he.net -t 10 --json 2>/dev/null | \
        python3 -c "
import json,sys
try:
    d=json.load(sys.stdin)
    sent=d['end']['sum_sent']['bits_per_second']/1e6
    recv=d['end']['sum_received']['bits_per_second']/1e6
    print(f'  Upload:   {sent:.2f} Mbps')
    print(f'  Download: {recv:.2f} Mbps')
    retrans=d['end']['sum_sent'].get('retransmits',0)
    print(f'  Retransmits: {retrans}')
except: print('  iperf3 server در دسترس نیست یا خطا رخ داد')
" | tee -a $OUTPUT
else
    echo "iperf3 نصب نیست. نصب: sudo apt install iperf3" | tee -a $OUTPUT
    echo "برای تست bandwidth دو سرور لازم است:" | tee -a $OUTPUT
    echo "  سرور: iperf3 -s" | tee -a $OUTPUT
    echo "  کلاینت: iperf3 -c <server_ip> -t 30" | tee -a $OUTPUT
fi

# ۴. تست MTU
echo -e "\n--- ۴. تست MTU (Maximum Transmission Unit) ---" | tee -a $OUTPUT
ping -c 1 -M do -s 1472 "$TARGET_HOST" 2>&1 | tee -a $OUTPUT

# ۵. آمار کلی شبکه
echo -e "\n--- ۵. آمار کلی شبکه ---" | tee -a $OUTPUT
ip -s link show | tee -a $OUTPUT

echo -e "\n========================================" | tee -a $OUTPUT
echo "گزارش عملکرد در فایل $OUTPUT ذخیره شد."
