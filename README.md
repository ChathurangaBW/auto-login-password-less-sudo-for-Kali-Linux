# 🔐 Auto-Login & Password-less Sudo Enabler for Kali Linux

This repository contains a Bash automation script designed for **Kali Linux lab environments**, allowing you to:

- Enable **auto-login** for the user `kali`
- Enable **password-less sudo** (`NOPASSWD`)
- Automatically set the default password to `kali`
- Support both **LightDM** and **GDM3** display managers
- Deploy quickly in VMs, automation pipelines, MCP tools, and penetration-testing labs

---

## ⚠️ Security Warning

> **This script is ONLY for lab, demo, testing, and VM environments.  
Avoid using auto-login or password-less sudo on production, shared, or sensitive systems.**

---

## 🚀 Features

- ✔ **Auto-login** configuration  
- ✔ **Password-less sudo** (NOPASSWD)  
- ✔ **Automatic detection:** LightDM / GDM3  
- ✔ **Sudoers syntax validation** (safe)  
- ✔ Fully automated — **no manual editing**  
- ✔ Perfect for labs, MCP testing, or CI images  

---

## 📦 Installation & Usage

### **1️⃣ Clone the repository**
```bash
git clone https://github.com/ChathurangaBW/auto-login-password-less-sudo-for-Kali-Linux.git
cd auto-login-password-less-sudo-for-Kali-Linux
sudo bash kali-autologin-sudo.sh
reboot



