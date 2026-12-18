# Kali desktop setup

Small scripts and configs from my Kali Linux (XFCE) laptop.

## bin/
- `battery-widget` - starts a battery conky and lines it up under the Wi-Fi conky.
- `panel-nostrut` - clears the xfce4-panel strut so windows can overlap the panel.
- `plank-keepalive` - restarts the Plank dock if it exits.
- `pixel-office-widget.sh` - runs the OpenCode Pixel Office as a borderless bottom-right desktop widget on Xfwm4 (DOCK window type plus an unmap/remap trick; notes in the file).
- `whatsapp.sh` - WhatsApp Web as a phone-sized, always-on-top Chromium app window.
- `windows-vm.sh` - QEMU/KVM Windows VM for iTunes, with Apple USB passthrough and an SMB share of ~/Music.

## automation/
- `hotspot.sh` - turns a USB Wi-Fi adapter (wlan1) into a hotspot that shares wlan0, with Docker firewall rules allowed. Set your own SSID and password at the top.
- `setup-lid-shutdown.sh` - closing the lid shuts down after 10 minutes; opening it cancels. Run as root.
- `wifi-switching.txt` - monitor/managed mode notes.

## conky/
Wi-Fi speed monitor, nearby networks, hotspot status and battery widgets.

## autostart/
XFCE autostart entries for the above. Copy to `~/.config/autostart/`.

## omdrop/
`kali-ax201.patch` - patch for [omdrop-nix](https://github.com/nsrkn2n/omdrop-nix) so iPhone to Kali AirDrop works on an Intel AX201 (kernel 6.18): uses the host's nmcli and forces the station-to-cell path.
