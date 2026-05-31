# مدل OSI و Troubleshooting شبکه

## مدل OSI چیست؟

مدل OSI (Open Systems Interconnection) یک چارچوب مفهومی است که ارتباطات شبکه را به ۷ لایه تقسیم می‌کند.
هر لایه وظیفه مشخصی دارد و با لایه‌های بالا و پایین خود تعامل می‌کند.

---

## ۷ لایه مدل OSI

### Layer 1 - Physical (فیزیکی)
**وظیفه:** انتقال بیت‌های خام روی محیط فیزیکی (کابل، فیبر، امواج رادیویی)
- سروکار با: ولتاژ، فرکانس، کانکتور، کابل
- **ابزار Linux:** `ethtool eth0` ، `mii-tool` ، `dmesg | grep eth`

### Layer 2 - Data Link (پیوند داده)
**وظیفه:** انتقال فریم بین دو نود مجاور، آدرس‌دهی MAC، تشخیص خطا
- پروتکل‌ها: Ethernet, Wi-Fi (802.11), ARP
- **ابزار Linux:** `ip link show` ، `arp -a` ، `tcpdump -e`

### Layer 3 - Network (شبکه)
**وظیفه:** مسیریابی پکت‌ها بین شبکه‌های مختلف، آدرس‌دهی IP
- پروتکل‌ها: IP, ICMP, OSPF, BGP
- **ابزار Linux:** `ip route` ، `ping` ، `traceroute` ، `ip addr`

### Layer 4 - Transport (حمل‌ونقل)
**وظیفه:** انتقال end-to-end قابل اعتماد، کنترل جریان، پورت‌بندی
- پروتکل‌ها: TCP, UDP
- **ابزار Linux:** `ss -tunap` ، `netstat -tulnp` ، `nmap`

### Layer 5 - Session (نشست)
**وظیفه:** ایجاد، مدیریت و پایان دادن به نشست‌های ارتباطی
- پروتکل‌ها: SSH, RPC, NetBIOS
- **ابزار Linux:** `who` ، `ss -s` ، `netstat -an`

### Layer 6 - Presentation (ارائه)
**وظیفه:** رمزنگاری، فشرده‌سازی و تبدیل فرمت داده
- پروتکل‌ها: SSL/TLS, JPEG, ASCII
- **ابزار Linux:** `openssl s_client -connect host:443` ، `curl -v`

### Layer 7 - Application (کاربرد)
**وظیفه:** سرویس‌های شبکه مستقیم برای کاربر نهایی
- پروتکل‌ها: HTTP, HTTPS, DNS, FTP, SMTP
- **ابزار Linux:** `curl` ، `wget` ، `dig` ، `nslookup` ، `telnet`

---

## سناریو: کاربر نمی‌تواند به Website دسترسی داشته باشد

### گام به گام از Layer 1 تا Layer 7:

---

### ✅ Layer 1 - Physical: آیا کابل یا Wi-Fi متصل است؟
```bash
# بررسی وضعیت فیزیکی اینترفیس
ip link show
ethtool eth0         # بررسی سرعت و وضعیت لینک
dmesg | grep eth0    # خطاهای سخت‌افزاری
```
**چه بررسی کنیم؟** چراغ کارت شبکه، کابل، وضعیت UP/DOWN اینترفیس

---

### ✅ Layer 2 - Data Link: آیا ARP کار می‌کند؟
```bash
# بررسی آدرس MAC و ARP table
ip link show
arp -a
arping -I eth0 192.168.1.1   # تست ARP به gateway
```
**چه بررسی کنیم؟** جدول ARP، آدرس MAC، تنظیمات اینترفیس

---

### ✅ Layer 3 - Network: آیا IP و Routing درست است؟
```bash
# بررسی IP و routing
ip addr show
ip route show
ping -c 4 192.168.1.1        # تست gateway
ping -c 4 8.8.8.8            # تست اینترنت با IP
traceroute 8.8.8.8           # trace مسیر
```
**چه بررسی کنیم؟** آدرس IP، subnet mask، default gateway، جدول routing

---

### ✅ Layer 4 - Transport: آیا پورت‌های لازم باز هستند؟
```bash
# بررسی پورت‌ها و اتصالات
ss -tunap
nmap -p 80,443 website.com
telnet website.com 80
```
**چه بررسی کنیم؟** پورت 80/443 باز باشد، firewall بلاک نکند

---

### ✅ Layer 5 - Session: آیا نشست برقرار می‌شود؟
```bash
# بررسی نشست‌های فعال
ss -s
netstat -an | grep ESTABLISHED
curl -v --max-time 10 http://website.com
```
**چه بررسی کنیم؟** timeout، تعداد اتصالات همزمان، session management

---

### ✅ Layer 6 - Presentation: آیا SSL/TLS درست کار می‌کند؟
```bash
# بررسی گواهی SSL
openssl s_client -connect website.com:443
curl -v https://website.com
openssl verify cert.pem
```
**چه بررسی کنیم؟** گواهی SSL معتبر باشد، cipher suite پشتیبانی شود

---

### ✅ Layer 7 - Application: آیا DNS و HTTP درست کار می‌کند؟
```bash
# بررسی DNS و پاسخ HTTP
dig website.com
nslookup website.com
curl -I http://website.com      # بررسی HTTP header
wget --spider http://website.com
```
**چه بررسی کنیم؟** DNS resolve شود، سرور پاسخ 200 OK بدهد، مشکل محتوای سایت

---

## جدول خلاصه

| لایه | مشکل احتمالی | دستور تشخیص |
|------|-------------|------------|
| 1 | کابل قطع، کارت شبکه خراب | `ip link show`, `ethtool` |
| 2 | ARP fail، MAC conflict | `arp -a`, `arping` |
| 3 | IP اشتباه، gateway نادرست | `ip addr`, `ping gateway` |
| 4 | پورت بسته، firewall | `ss -tunap`, `nmap` |
| 5 | Session timeout | `netstat`, `curl -v` |
| 6 | SSL certificate خراب | `openssl s_client` |
| 7 | DNS fail، HTTP error | `dig`, `curl -I` |
