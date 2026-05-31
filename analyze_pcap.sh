#!/bin/bash
# سوال ششم: تحلیل فایل‌های pcap با tshark
OUTPUT="analysis_wireshark.txt"

echo "========================================" | tee $OUTPUT
echo "       تحلیل فایل‌های pcap با tshark" | tee -a $OUTPUT
echo "تاریخ: $(date)" | tee -a $OUTPUT
echo "========================================" | tee -a $OUTPUT

# تحلیل فایل HTTP
if [ -f "http_capture.pcap" ]; then
    echo -e "\n=== تحلیل فایل http_capture.pcap ===" | tee -a $OUTPUT

    echo -e "\n--- تعداد TCP Connection های برقرار شده (SYN/ACK) ---" | tee -a $OUTPUT
    tshark -r http_capture.pcap -Y "tcp.flags.syn==1 && tcp.flags.ack==0" \
        -T fields -e ip.src -e ip.dst -e tcp.dstport 2>/dev/null | tee -a $OUTPUT
    TCP_COUNT=$(tshark -r http_capture.pcap -Y "tcp.flags.syn==1 && tcp.flags.ack==0" 2>/dev/null | wc -l)
    echo "تعداد کل TCP connections: $TCP_COUNT" | tee -a $OUTPUT

    echo -e "\n--- بررسی Packet Loss و TCP Retransmission ---" | tee -a $OUTPUT
    tshark -r http_capture.pcap -Y "tcp.analysis.retransmission" 2>/dev/null | tee -a $OUTPUT
    RETRANS=$(tshark -r http_capture.pcap -Y "tcp.analysis.retransmission" 2>/dev/null | wc -l)
    echo "تعداد Retransmission: $RETRANS" | tee -a $OUTPUT

    echo -e "\n--- میانگین RTT ---" | tee -a $OUTPUT
    tshark -r http_capture.pcap -Y "tcp.analysis.ack_rtt" \
        -T fields -e tcp.analysis.ack_rtt 2>/dev/null | \
        awk '{sum+=$1; count++} END {if(count>0) printf "میانگین RTT: %.4f ثانیه\n", sum/count}' | tee -a $OUTPUT
else
    echo "فایل http_capture.pcap یافت نشد." | tee -a $OUTPUT
fi

# تحلیل فایل DNS
if [ -f "dns_capture.pcap" ]; then
    echo -e "\n=== تحلیل فایل dns_capture.pcap ===" | tee -a $OUTPUT

    echo -e "\n--- تعداد DNS Query ها و دامنه‌های درخواست شده ---" | tee -a $OUTPUT
    tshark -r dns_capture.pcap -Y "dns.flags.response==0" \
        -T fields -e dns.qry.name 2>/dev/null | sort | uniq -c | sort -rn | tee -a $OUTPUT
    DNS_COUNT=$(tshark -r dns_capture.pcap -Y "dns.flags.response==0" 2>/dev/null | wc -l)
    echo "تعداد کل DNS Query: $DNS_COUNT" | tee -a $OUTPUT
else
    echo "فایل dns_capture.pcap یافت نشد." | tee -a $OUTPUT
fi

echo -e "\nتحلیل در فایل $OUTPUT ذخیره شد."
