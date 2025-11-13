Auto-Login & Password-less Sudo Enabler for Kali Linux

This repository contains a Bash automation script that:

Enables auto-login for the user kali

Enables password-less sudo (NOPASSWD)

Sets the default password to kali

Supports multiple display managers (lightdm, gdm3)

Designed for Kali Linux lab environments (VMs, automation setups, MCP tools, pentest labs)

⚠️ Security Warning:
This script is intended only for lab use. Auto-login and password-less sudo should never be used on production or shared systems.

🚀 Features

✔ Auto-login configuration

✔ Password-less sudo setup

✔ Automatic detection of LightDM vs GDM3

✔ Safe sudoers file validation

✔ Fully automated, no manual interaction

✔ Ideal for VM lab builds, test environments, and automation tools

🛠️ How to Use

Clone the repository:

git clone https://github.com/<your-username>/<repo-name>.git
cd <repo-name>


Run the script:

sudo bash kali-autologin-sudo.sh


Reboot:

reboot

📌 Requirements

Kali Linux (any recent version)

Root privileges

Default user: kali

Default password: kali

⚡ Use Cases

Automated VM setups

Pentesting lab environments

MCP testing

CI/CD test images

Fast workstation provisioning

Custom ISO builds

🛑 Disclaimer

This project is for educational, testing, and lab research.
Do NOT use it on:

Production machines

Shared computers

Systems containing sensitive data
