#!/bin/bash
set -e

USER_NAME="kali"
USER_PASS="kali"

# Must be run as root
if [[ $EUID -ne 0 ]]; then
  echo "[-] Please run this script as root (use: sudo bash $0)"
  exit 1
fi

# Check user exists
if ! id "$USER_NAME" &>/dev/null; then
  echo "[-] User '$USER_NAME' does not exist."
  exit 1
fi

echo "[+] Setting password for user '$USER_NAME'..."
echo "$USER_NAME:$USER_PASS" | chpasswd

echo "[+] Enabling passwordless sudo for '$USER_NAME'..."
SUDO_FILE="/etc/sudoers.d/010_${USER_NAME}-nopasswd"
echo "$USER_NAME ALL=(ALL:ALL) NOPASSWD: ALL" > "$SUDO_FILE"
chmod 440 "$SUDO_FILE"

# Validate sudoers syntax
if ! visudo -cf "$SUDO_FILE" >/dev/null; then
  echo "[-] visudo reported an error in $SUDO_FILE. Reverting."
  rm -f "$SUDO_FILE"
  exit 1
fi

echo "[+] Passwordless sudo configured."

# Enable autologin based on display manager
DM_FILE="/etc/X11/default-display-manager"
if [[ -f "$DM_FILE" ]]; then
  DM=$(basename "$(cat "$DM_FILE")")
else
  DM=""
fi

echo "[+] Detected display manager: ${DM:-unknown}"

case "$DM" in
  lightdm)
    echo "[+] Configuring autologin for lightdm..."
    mkdir -p /etc/lightdm/lightdm.conf.d
    AUTOLOGIN_CONF="/etc/lightdm/lightdm.conf.d/50-${USER_NAME}-autologin.conf"
    cat > "$AUTOLOGIN_CONF" <<EOF
[Seat:*]
autologin-user=${USER_NAME}
autologin-user-timeout=0
EOF
    echo "[+] lightdm autologin config written to $AUTOLOGIN_CONF"
    ;;

  gdm3)
    echo "[+] Configuring autologin for gdm3..."
    GDM_CONF="/etc/gdm3/custom.conf"
    if [[ -f "$GDM_CONF" ]]; then
      cp "$GDM_CONF" "${GDM_CONF}.bak.$(date +%s)"
    fi

    # Ensure [daemon] section exists
    if ! grep -q "^\[daemon\]" "$GDM_CONF" 2>/dev/null; then
      echo "[daemon]" >> "$GDM_CONF"
    fi

    # Enable autologin
    if grep -q "^#\?AutomaticLoginEnable=" "$GDM_CONF"; then
      sed -i "s/^#\?AutomaticLoginEnable=.*/AutomaticLoginEnable=true/" "$GDM_CONF"
    else
      echo "AutomaticLoginEnable=true" >> "$GDM_CONF"
    fi

    if grep -q "^#\?AutomaticLogin=" "$GDM_CONF"; then
      sed -i "s/^#\?AutomaticLogin=.*/AutomaticLogin=${USER_NAME}/" "$GDM_CONF"
    else
      echo "AutomaticLogin=${USER_NAME}" >> "$GDM_CONF"
    fi

    echo "[+] gdm3 autologin configured in $GDM_CONF (backup created if existed)."
    ;;

  *)
    echo "[!] Unknown or unsupported display manager: '$DM'"
    echo "    Passwordless sudo is configured."
    echo "    You may need to configure graphical autologin manually."
    ;;
esac

echo "[+] All done."
echo "[*] Reboot your system to apply autologin."
