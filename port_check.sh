#!/bin/bash
# سوال هفتم: تست اتصال با Telnet - port_check.sh

TARGET=${1:-"localhost"}
OUTPUT="port_check_report.txt"

echo "========================================" | tee $OUTPUT
echo "       گزارش تست پورت‌ها" | tee -a $OUTPUT
echo "هدف: $TARGET" | tee -a $OUTPUT
echo "تاریخ: $(date)" | tee -a $OUTPUT
echo "========================================" | tee -a $OUTPUT

check_port() {
    local host=$1
    local port=$2
    local service=$3
    
    # استفاده از timeout و bash /dev/tcp به جای telnet برای قابلیت اطمینان بیشتر
    if timeout 3 bash -c "echo >/dev/tcp/$host/$port" 2>/dev/null; then
        echo "✅ پورت $port ($service): باز و در دسترس" | tee -a $OUTPUT
    else
        echo "❌ پورت $port ($service): بسته یا غیرقابل دسترس" | tee -a $OUTPUT
    fi
}

echo -e "\n--- تست پورت‌ها روی $TARGET ---" | tee -a $OUTPUT

check_port "$TARGET" 80  "HTTP"
check_port "$TARGET" 22  "SSH"
check_port "$TARGET" 3306 "MySQL"

echo -e "\n--- تست با netcat (nc) برای اطمینان بیشتر ---" | tee -a $OUTPUT
for port in 80 22 3306; do
    result=$(nc -zv -w 3 "$TARGET" "$port" 2>&1)
    echo "$result" | tee -a $OUTPUT
done

echo -e "\nگزارش در فایل $OUTPUT ذخیره شد."
