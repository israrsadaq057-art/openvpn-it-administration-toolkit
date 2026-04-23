**Firewall Timeout - Complete Deep Dive**



\## The 7 Firewall Layers



| **Layer** | **Location** | **Common Issue** | **Fix** |

|-------|----------|--------------|-----|

| 1 | Windows Firewall | Not running as admin | Run as Administrator |

| 2 | Windows Profile | Public network | Change to Private |

| 3 | Antivirus | Norton/Avast blocking | Add exception |

| 4 | Home Router | SPI firewall | Enable VPN passthrough |

| 5 | ISP | UDP 1194 throttling | Switch to TCP/443 |

| 6 | Cloud Firewall | AWS SG missing rule | Add UDP 1194 inbound |

| 7 | Server Firewall | iptables blocking | `iptables -A INPUT -p udp --dport 1194 -j ACCEPT` |





**Most Common Issues by Frequency**



Run as Administrator ████████████████████ 35%



Public network profile ████████████ 20%



Antivirus blocking ████████ 15%



Router SPI firewall ██████ 10%



ISP throttling ████ 8%







**ISP Throttling Fix (Most Effective)**





Edit .ovpn file

proto tcp

remote vpn.company.com 443



**Quick Diagnostic Commands**



**# Test port connectivity**

Test-NetConnection vpn.company.com -Port 1194



**# Check current network profile**

Get-NetConnectionProfile



**# Check Windows Firewall rules**

netsh advfirewall firewall show rule name=all | findstr OpenVPN

