# 🛡️ IP Monitor Tray – OPSEC Awareness Tool (Linux)

A lightweight Linux taskbar-based IP monitoring tool designed for pentesters, security learners, and privacy-conscious users.
It continuously monitors your public IP status, detects VPN/proxy usage, and provides real-time visual feedback using color-coded tray indicators.

---

## 🔍 Features
 - 🔄 Auto-refreshes every 5 seconds
 - 🌐 Detects public IP changes
 - 🧠 Heuristic detection of:
 - Direct ISP connection

- VPN / Proxy / Hosting IP

- 🚦 Color-coded OPSEC indicators:

  - 🔴 Red – Direct ISP (No proxy/VPN)
          
  - 🟢 Green – Proxy / VPN detected

  - 🟡 Yellow – IP change detected

- 🖱 Click tray icon to view:

  - Public IP

  - City & Country

  - Connection status

  - Last update time

- 🚀 Auto-start on login (via Startup Applications)

---

## Use Case

### This tool is designed to provide instant OPSEC awareness during activities like:

  - Web application testing

  - Network reconnaissance

  - VPN / proxy usage verification

  - CTFs and labs

  - General privacy monitoring

It helps answer the critical question:

>**“Where is my traffic exiting right now?”**

---

## 🧪 Detection Logic

The tool uses:

  - Public IP lookup via ip-api.com

  - Proxy & hosting IP flags

  - IP change detection logic

  - System tray notifications using yad

>⚠️ Detection is heuristic-based, intended for awareness, not attribution.

---

## 🚀 How to Run

### 🔧 Requirements

```bash
sudo apt install yad curl jq -y
```

### Cloning

```bash
git clone https://github.com/Zentrix006/IP_MON.git
```

```bash
cd IP_MON
```

### ▶️ Run the tool

```bash
chmod +x mon.sh
bash mon.sh
```
---

## 🔁 Enable Auto-Start (Recommended)

### Using Startup Applications (Kali / Ubuntu / GNOME)

1. Open Startup Applications

2. Click Add

3. Enter:
  - Name: IP Monitor Tray
  - Command:
```bash
bash /home/kali/Desktop/IP_MON/mon.sh 
```

4. Save and reboot

The tool will now start automatically at login.

---

## Visual Indicators

| Status | Indicator | Task Bar Indicator | Meaning |
|--------|-----------|-------------------|---------|
| 🔴 Red | Direct ISP | <img width="37" height="37" alt="Screenshot 2026-01-09 084548" src="https://github.com/user-attachments/assets/402549da-3152-4336-affc-fca07190081f" />  | Traffic exiting without VPN/proxy |
| 🟢 Green | VPN / Proxy |<img width="36" height="34" alt="image" src="https://github.com/user-attachments/assets/5e4aa014-f54e-4d1b-9115-56934b7dc253" /> | Proxy or VPN detected |
| 🟡 Yellow | IP Change | <img width="35" height="36" alt="image" src="https://github.com/user-attachments/assets/f03b9ff8-c153-456c-98d9-0f4bee095ee6" /> | Network state changed |

---

## 🔐 Ethical Usage

This tool:
  - Does not perform scanning or exploitation

  - Does not collect or transmit user data

  - Is intended for defensive awareness and learning

  - Should only be used on systems you own or are authorized to use

---

## 📘 About This Project

This project was created as part of a cybersecurity learning and OPSEC awareness workflow.

It focuses on:

  - Understanding network exit points

  - Recognizing VPN / proxy state changes

  - Building simple but effective defensive tooling

  - Improving situational awareness during security testing

---

## 🙋‍♂️ Developed By

**Arnoldo Felix R**  
Aspiring Cybersecurity Student | CTF Player | Python & Linux Enthusiast  
📍 Based in India 🇮🇳  
🧠 Computer Science Student (GITAM University)

---

## 📬 Contact Me

- 📧 Email: [arnoldofelix146@gmail.com](mailto:arnoldofelix146@gmail.com)
- 💼 LinkedIn: [Arnoldo Felix R](https://www.linkedin.com/in/arnoldo-felix-r-30123b313)  


