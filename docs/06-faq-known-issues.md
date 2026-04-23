**# FAQ \& Known Issues**



**## Q1: Why does VPN work from coffee shop but not from home?**



\*\*A:\*\* ISP or home router is blocking. Try:

1\. Reboot router

2\. Enable VPN passthrough in router settings

3\. Switch .ovpn from UDP to TCP on port 443



**## Q2: VPN connects but I can't access anything?**



\*\*A:\*\* OpenVPN needs admin rights. Right-click → Run as Administrator.



**## Q3: "Authentication failed" even with correct password?**



\*\*A:\*\* Account may be locked after too many failed attempts. Contact IT to unlock.



**## Q4: VPN is extremely slow?**



\*\*A:\*\* ISP may be throttling UDP port 1194. Switch to TCP port 443.



**## Known Issues by Router Brand**



| **Router** **| Issue** | **Solution** |

|--------|-------|----------|

| TP-Link | SPI firewall aggressive | Enable VPN passthrough |

| Netgear | Default blocks VPN | Update firmware |

| Google WiFi | No VPN settings | Use TCP/443 |

| Eero | Works well | No action needed |



**## Quick Reference Card**





**# Unlock user**

sacli --user username --key "prop\_lock" --value "false" UserPropPut



**# Generate new token**

sacli --user username --token\_expire="2880" AddProfileToken



**# Force disconnect**

sacli --user username --kill "Reason" DisconnectUser



**# Check server status**

systemctl status openvpn-server@server

