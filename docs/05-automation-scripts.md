**Automation Scripts - Complete Reference**



**Script 1: onboard-user.ps1 (PowerShell)**



```powershell

param(

&#x20;   \[string]$Username,

&#x20;   \[string]$Email,

&#x20;   \[int]$ExpiryMinutes = 2880

)



Write-Host "Onboarding $Username..." -ForegroundColor Cyan



\# SSH into server and run commands

$commands = @"

sudo adduser --disabled-password --gecos "" $Username

sudo sacli --user $Username --key "type" --value "user\_connect" UserPropPut

sudo sacli --user $Username --token\_expire="$ExpiryMinutes" AddProfileToken

"@



$output = ssh admin@vpn.company.com $commands

$tokenUrl = ($output | Select-String "openvpn://").Line



Write-Host "Token generated: $tokenUrl" -ForegroundColor Green







**Script 2: bulk-onboard.ps1**



powershell

$users = @(

&#x20;   @{username="john.doe"; email="john.doe@company.com"},

&#x20;   @{username="jane.smith"; email="jane.smith@company.com"},

&#x20;   @{username="bob.johnson"; email="bob.johnson@company.com"}

)



foreach ($user in $users) {

&#x20;   Write-Host "Processing $($user.username)..."

&#x20;   # Onboarding logic here

}



**Script 3: check-vpn-health.ps1**



powershell

Write-Host "=== VPN Health Check ===" -ForegroundColor Cyan



\# Check if running as admin

$isAdmin = (\[Security.Principal.WindowsPrincipal] \[Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole(\[Security.Principal.WindowsBuiltInRole]::Administrator)

if ($isAdmin) { Write-Host "Running as Administrator" -ForegroundColor Green }

else { Write-Host "NOT running as Administrator" -ForegroundColor Red }



\# Check network profile

$profile = (Get-NetConnectionProfile).NetworkCategory

if ($profile -eq "Private") { Write-Host "Network: Private" -ForegroundColor Green }

else { Write-Host "Network: $profile (should be Private)" -ForegroundColor Red }



\# Test VPN port

$result = Test-NetConnection vpn.company.com -Port 1194 -WarningAction SilentlyContinue

if ($result.TcpTestSucceeded) { Write-Host "Port 1194 reachable" -ForegroundColor Green }

else { Write-Host "Port 1194 NOT reachable" -ForegroundColor Red }

