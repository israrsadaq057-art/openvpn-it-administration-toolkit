# VPN Health Check Script
# Run this on employee's computer to diagnose VPN issues

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  OpenVPN Health Check Tool v2.0" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$passCount = 0
$failCount = 0

# Check 1: Administrator rights
Write-Host "[1/6] Checking Administrator rights..." -ForegroundColor Yellow
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if ($isAdmin) {
    Write-Host "      Running as Administrator" -ForegroundColor Green
    $passCount++
} else {
    Write-Host "       NOT running as Administrator" -ForegroundColor Red
    Write-Host "      → Right-click OpenVPN and select 'Run as Administrator'" -ForegroundColor White
    $failCount++
}

# Check 2: Network profile
Write-Host "[2/6] Checking network profile..." -ForegroundColor Yellow
$profile = (Get-NetConnectionProfile).NetworkCategory
if ($profile -eq "Private") {
    Write-Host "       Network: Private" -ForegroundColor Green
    $passCount++
} else {
    Write-Host "       Network: $profile (should be Private)" -ForegroundColor Red
    Write-Host "      → Run: Set-NetConnectionProfile -NetworkCategory Private" -ForegroundColor White
    $failCount++
}

# Check 3: VPN port connectivity
Write-Host "[3/6] Testing VPN port connectivity..." -ForegroundColor Yellow
$vpnServer = Read-Host "      Enter VPN server address (e.g., vpn.company.com)"
$result = Test-NetConnection $vpnServer -Port 1194 -WarningAction SilentlyContinue -ErrorAction SilentlyContinue
if ($result.TcpTestSucceeded) {
    Write-Host "       Port 1194 reachable" -ForegroundColor Green
    $passCount++
} else {
    Write-Host "       Port 1194 NOT reachable" -ForegroundColor Red
    Write-Host "      → Check firewall, router, or ISP" -ForegroundColor White
    $failCount++
}

# Check 4: OpenVPN process
Write-Host "[4/6] Checking OpenVPN process..." -ForegroundColor Yellow
$openvpnProcess = Get-Process -Name "openvpn*" -ErrorAction SilentlyContinue
if ($openvpnProcess) {
    Write-Host "      OpenVPN process running" -ForegroundColor Green
    $passCount++
} else {
    Write-Host "       OpenVPN process not found" -ForegroundColor Yellow
    Write-Host "      → Start OpenVPN GUI" -ForegroundColor White
}

# Check 5: DNS resolution
Write-Host "[5/6] Checking DNS resolution..." -ForegroundColor Yellow
try {
    $dnsResult = Resolve-DnsName $vpnServer -ErrorAction Stop
    Write-Host "       DNS resolves to: $($dnsResult.IPAddress)" -ForegroundColor Green
    $passCount++
} catch {
    Write-Host "       DNS resolution failed" -ForegroundColor Red
    Write-Host "      → Check if VPN server address is correct" -ForegroundColor White
    $failCount++
}

# Check 6: Windows Firewall
Write-Host "[6/6] Checking Windows Firewall..." -ForegroundColor Yellow
$firewallRule = netsh advfirewall firewall show rule name="OpenVPN" 2>$null
if ($firewallRule -match "Allow") {
    Write-Host "      OpenVPN firewall rule exists" -ForegroundColor Green
    $passCount++
} else {
    Write-Host "      OpenVPN firewall rule not found" -ForegroundColor Yellow
    Write-Host "      → Run: netsh advfirewall firewall add rule name='OpenVPN' dir=out program='C:\Program Files\OpenVPN\bin\openvpn.exe' action=allow" -ForegroundColor White
}

# Summary
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  HEALTH CHECK SUMMARY" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Passed: $passCount/6" -ForegroundColor Green
Write-Host "Failed: $failCount/6" -ForegroundColor Red
Write-Host ""

if ($failCount -eq 0) {
    Write-Host "All checks passed! VPN should work normally." -ForegroundColor Green
} else {
    Write-Host "$failCount issues found. Fix them above and retry." -ForegroundColor Yellow
}

Write-Host ""