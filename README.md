# HW_L4_01 - Network Exercises | تمرینات شبکه

تمرینات درس Linux - بخش شبکه

## فهرست فایل‌ها

| فایل | سوال | توضیح |
|------|------|-------|
| `network_info.sh` | تمرین ۱ | نمایش اطلاعات پایه شبکه |
| `netcfg.yaml` | تمرین ۲ | تنظیم IP استاتیک با Netplan |
| `connectivity_test.sh` | تمرین ۳ | تست اتصال و DNS |
| `port_status.sh` | سوال ۴ | بررسی وضعیت پورت‌ها |
| `capture.sh` | سوال ۵ | Capture پکت با tcpdump |
| `analyze_pcap.sh` | سوال ۶ | تحلیل فایل‌های pcap با tshark |
| `port_check.sh` | سوال ۷ | تست اتصال به پورت‌ها |
| `osi_troubleshooting.md` | سوال ۸ | مدل OSI و Troubleshooting |
| `firewall_setup.sh` | سوال ۹ | تنظیم Firewall با UFW |
| `dns_setup.sh` | سوال ۱۰ | تنظیم DNS داخلی |
| `routing_analysis.sh` | سوال ۱۱ | تحلیل مسیریابی |
| `tcp_udp_comparison.md` | سوال ۱۲ | مقایسه TCP و UDP |
| `performance_test.sh` | سوال ۱۳ | تست عملکرد شبکه |

## نحوه اجرا

```bash
# دادن permission به اسکریپت‌ها
chmod +x *.sh

# اجرای هر تمرین
sudo bash network_info.sh
sudo bash connectivity_test.sh
sudo bash port_status.sh
sudo bash capture.sh
sudo bash analyze_pcap.sh
sudo bash port_check.sh localhost
sudo bash firewall_setup.sh
sudo bash dns_setup.sh
sudo bash routing_analysis.sh
sudo bash performance_test.sh
```

## نیازمندی‌ها

```bash
sudo apt update
sudo apt install -y net-tools iproute2 tcpdump tshark \
     netcat-openbsd nmap traceroute mtr iperf3 \
     dnsutils ufw curl wget
```
