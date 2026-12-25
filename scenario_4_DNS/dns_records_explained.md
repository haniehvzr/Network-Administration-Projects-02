# DNS Record Types

## 1. A Record

An A record maps a domain name to an IPv4 address.

**Real-world Use Case:**

When a user visits a website, the DNS resolver uses the A record to find the IPv4 address of the web server.

**Command:**
```bash
dig google.com A
```

**Actual Output:**
```text
google.com. 30 IN A 142.251.110.101
google.com. 30 IN A 142.251.110.113
google.com. 30 IN A 142.251.110.100
google.com. 30 IN A 142.251.110.138
google.com. 30 IN A 142.251.110.139
google.com. 30 IN A 142.251.110.102
```

**Result:** Successfully retrieved six IPv4 addresses.

---

## 2. AAAA Record

An AAAA record maps a domain name to an IPv6 address.

**Real-world Use Case:**

It allows users to access websites through IPv6 networks.

**Command:**
```bash
dig google.com AAAA
```

**Actual Output:**
```text
google.com. 179 IN AAAA 2a00:1450:4018:811::200e
```

**Result:** Successfully retrieved an IPv6 address.

---

## 3. CNAME Record

A CNAME record maps one domain name to another domain name.

**Real-world Use Case:**

It is commonly used to point a subdomain such as www to another hostname or a hosting service.

**Command:**
```bash
dig www.cloudflare.com CNAME
```

**Actual Output:**
; <<>> DiG 9.20.24-1ubuntu0.5-Ubuntu <<>> www.cloudflare.com CNAME
;; global options: +cmd
;; Got answer:
;; ->>HEADER<<- opcode: QUERY, status: NOERROR, id: 6012
;; flags: qr rd ra; QUERY: 1, ANSWER: 0, AUTHORITY: 1, ADDITIONAL: 1

;; OPT PSEUDOSECTION:
; EDNS: version: 0, flags:; udp: 65494
;; QUESTION SECTION:
;www.cloudflare.com.		IN	CNAME

;; AUTHORITY SECTION:
www.cloudflare.com.	1800	IN	SOA	jule.ns.cloudflare.com. dns.cloudflare.com. 2423655401 10000 2400 604800 1800

;; Query time: 116 msec
;; SERVER: 127.0.0.53#53(127.0.0.53) (UDP)
;; WHEN: Fri Dec 25 21:53:36 +0330 2026
;; MSG SIZE  rcvd: 95



**Result:** No CNAME record was returned for this query. The DNS response was successful, but the requested record was not present in the answer section.

---

## 4. MX Record

An MX record specifies which mail servers receive emails for a domain.

**Real-world Use Case:**

Email services use MX records to determine where incoming emails should be delivered.

**Command:**
```bash
dig gmail.com MX
```

**Actual Output:**
```text
gmail.com. 433 IN MX 5 gmail-smtp-in.l.google.com.
gmail.com. 433 IN MX 30 alt3.gmail-smtp-in.l.google.com.
gmail.com. 433 IN MX 20 alt2.gmail-smtp-in.l.google.com.
gmail.com. 433 IN MX 10 alt1.gmail-smtp-in.l.google.com.
gmail.com. 433 IN MX 40 alt4.gmail-smtp-in.l.google.com.
```

**Result:** Successfully retrieved five mail servers with different priorities.

---

## 5. TXT Record

A TXT record stores text information in DNS.

**Real-world Use Case:**

TXT records are commonly used for domain ownership verification and email security configurations such as SPF, DKIM, and DMARC.

**Command:**
```bash
dig cloudflare.com TXT
```

**Actual Output:**
;; communications error to 127.0.0.53#53: timed out
;; communications error to 127.0.0.53#53: timed out

; <<>> DiG 9.20.24-1ubuntu0.5-Ubuntu <<>> cloudflare.com TXT
;; global options: +cmd
;; Got answer:
;; ->>HEADER<<- opcode: QUERY, status: SERVFAIL, id: 39332
;; flags: qr rd ra; QUERY: 1, ANSWER: 0, AUTHORITY: 0, ADDITIONAL: 1

;; OPT PSEUDOSECTION:
; EDNS: version: 0, flags:; udp: 65494
;; QUESTION SECTION:
;cloudflare.com.			IN	TXT

;; Query time: 9 msec
;; SERVER: 127.0.0.53#53(127.0.0.53) (UDP)
;; WHEN: Fri Dec 25 21:54:53 +0330 2026
;; MSG SIZE  rcvd: 43




**Result:** No TXT records were returned in this DNS response.

---

## 6. NS Record

An NS record identifies the authoritative name servers responsible for a DNS domain.

**Real-world Use Case:**

When a domain uses a DNS provider, NS records identify the name servers responsible for managing its DNS records.

**Command:**
```bash
dig google.com NS
```

**Actual Output:**
```text
google.com. 6804 IN NS ns1.google.com.
google.com. 6804 IN NS ns3.google.com.
google.com. 6804 IN NS ns4.google.com.
google.com. 6804 IN NS ns2.google.com.
```

**Result:** Successfully retrieved four Google name servers.

---

## 7. SOA Record

An SOA (Start of Authority) record contains administrative information about a DNS zone.

It includes:

- Primary Name Server
- Responsible Person
- Serial Number
- Refresh Interval
- Retry Interval
- Expire Time
- Minimum TTL

**Real-world Use Case:**

SOA records are used in DNS zone management. Secondary DNS servers use the serial number to determine whether zone information has changed.

**Command:**
```bash
dig google.com SOA
```

**Actual Output:**
```text
google.com. 51 IN SOA ns1.google.com. dns-admin.google.com. 1049791880 900 900 1800 60
```

**Result:** Successfully retrieved the SOA record.

---

## Conclusion

DNS records provide different types of information required for domain name resolution and network services.

- A: Maps a domain to an IPv4 address.
- AAAA: Maps a domain to an IPv6 address.
- CNAME: Creates an alias for another domain name.
- MX: Identifies mail servers.
- TXT: Stores text information.
- NS: Identifies authoritative name servers.
- SOA: Contains DNS zone administrative information.

The `dig` command is a useful tool for inspecting DNS records and troubleshooting DNS configuration problems.