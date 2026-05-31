#!/bin/bash
# سوال پنجم: Packet Capture با tcpdump

INTERFACE=$(ip route | grep default | awk '{print $5}' | head -1)
echo "Interface شناسایی شده: $INTERFACE"

echo -e "\n--- Capture پکت‌های HTTP (پورت 80) به مدت 30 ثانیه ---"
sudo tcpdump -i "$INTERFACE" port 80 -w http_capture.pcap &
TCPDUMP_PID=$!
echo "در حال Capture پورت 80 به مدت 30 ثانیه... (PID: $TCPDUMP_PID)"
sleep 30
sudo kill $TCPDUMP_PID 2>/dev/null
echo "فایل http_capture.pcap ذخیره شد."

echo -e "\n--- Capture پکت‌های DNS (پورت 53) به مدت 30 ثانیه ---"
sudo tcpdump -i "$INTERFACE" port 53 -w dns_capture.pcap &
TCPDUMP_PID=$!
echo "در حال Capture DNS به مدت 30 ثانیه... (PID: $TCPDUMP_PID)"
sleep 30
sudo kill $TCPDUMP_PID 2>/dev/null
echo "فایل dns_capture.pcap ذخیره شد."

echo -e "\nهر دو فایل pcap. ذخیره شدند."
