&#x20;

**Troubleshooting Guide**



**Error 1: Authentication Failed**



\*\*Causes:\*\* Wrong password, expired token, locked account



\*\*Fix:\*\*



**Check if locked**

sacli --user john.doe UserPropGet | grep prop\_lock



**Unlock**

sacli --user john.doe --key "prop\_lock" --value "false" UserPropPut



**Generate new token**

sacli --user john.doe --token\_expire="2880" AddProfileToken



**Error 2: Connection Timeout**



Causes: Firewall, ISP throttling, wrong IP



**Fix (in order)**:



Run OpenVPN as Administrator



Change network to Private



Disable antivirus firewall temporarily



Enable router VPN passthrough



Switch .ovpn from UDP to TCP on port 443



**Error 3: TLS Handshake Failed**



Causes: Certificate expired, wrong system time



**Fix:**





\# Check employee's system date/time

\# Regenerate certificate

cd /etc/openvpn/easy-rsa

./easyrsa revoke john.doe

./easyrsa build-client-full john.doe nopass



**Error 4: Connected but No Internet**

Causes: IP forwarding disabled, missing NAT rule



**Fix:**



Enable IP forwarding

echo 'net.ipv4.ip\_forward=1' | sudo tee -a /etc/sysctl.conf

sudo sysctl -p



Add NAT rule

iptables -t nat -A POSTROUTING -s 10.8.0.0/24 -o eth0 -j MASQUERADE



**Troubleshooting Flowchart Priority**

Order	Check	Command

1	Run as Admin	Right-click OpenVPN → Run as Administrator

2	Network profile	Set-NetConnectionProfile -NetworkCategory Private

3	Antivirus	Add OpenVPN exception

4	Router	Enable VPN passthrough

5	ISP	Change to TCP/443

