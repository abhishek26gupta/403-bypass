# 🚀 403-Bypass Tool Usage Guide
### Check out my tools repo to know how I used this efficiently in bug hunting

## Installation
```bash
git clone https://github.com/abhishek26gupta/403-bypass.git
cd 403-bypass
mv 403-bypass.sh /usr/bin/403-bypass
chmod +x /usr/bin/403-bypass
cd ..
rm -rf 403-bypass
```

## 📌 Usage

```bash
403-bypass [URL/LIST]

-u, --url URL                   target DOMAIN.TLD/PATH
-l, --list FILE                 List of target URLs to scan
```

---

## 🛠️ Bypass Modes

* `--header`        Header Bypass
* `--protocol`      Protocol Bypass
* `--port`          Port Bypass
* `--HTTPmethod`    HTTP Method Bypass
* `--encode`        URL Encode Bypass
* `--SQLi`          Mod_Security & libinjection Bypass

---

## ⚡ All Bypasses

* `--exploit`       Complete Scan: 403/401 bypass modes

---

## 🔧 Custom Request Options

* `-c, --cookie COOKIE`
  Add cookie (e.g. `'token=abc; session=xyz'`)

* `-H, --add-header HEADER`
  Add custom header (repeatable)

---

# 💡 Examples & Scenarios

## 1. 🔹 Basic Single Target Scan

Run a complete bypass suite against a single forbidden endpoint.

```bash
403-bypass -u https://target.com/admin/secret --exploit
```

---

## 2. 🔹 Bulk Scanning from a Wordlist

Have a list of 403 endpoints from your reconnaissance phase? Feed them all into the script.

```bash
403-bypass -l urls.txt --exploit
```

---

## 3. 🔹 Authenticated Bypassing (Custom Headers)

If the endpoint requires an active session to test authorization flaws (IDOR/BOLA context), pass your Bearer token.

```bash
403-bypass -u https://target.com/api/v1/users \
  -H "Authorization: Bearer eyJhbGciOiJIUz..." \
  --header
```

---

## 4. 🔹 Authenticated Bypassing (Cookies)

Inject specific session cookies into the bypass requests.

```bash
403-bypass -u https://target.com/dashboard \
  -c "session=123456789; _ga=xyz" \
  --encode
```

---

## 5. 🔹 Combining Options (Advanced)

Run the script against a list of URLs, passing a custom User-Agent, a JWT token, and executing all exploit modules.

```bash
403-bypass -l admin_panels.txt \
  -H "Authorization: Bearer <token>" \
  -H "User-Agent: Custom-BugBounty-Agent" \
  --exploit
```

---

# ⚠️ Disclaimer

This tool is designed for **educational purposes** and for **authorized security testing only**.

You may only use this script against systems and networks where you have **explicit permission** to conduct vulnerability assessments.

The developers assume **no liability** and are **not responsible for any misuse or damage** caused by this tool.
