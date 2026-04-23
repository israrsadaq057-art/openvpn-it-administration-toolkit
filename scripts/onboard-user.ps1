# OpenVPN User Onboarding Script
# Usage: .\onboard-user.ps1 -Username "john.doe" -Email "john.doe@company.com"

param(
    [Parameter(Mandatory=$true)]
    [string]$Username,
    
    [Parameter(Mandatory=$true)]
    [string]$Email,
    
    [int]$ExpiryMinutes = 2880,
    
    [string]$VpnServer = "vpn.company.com"
)

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  OpenVPN User Onboarding Script v2.0" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Username: $Username" -ForegroundColor Yellow
Write-Host "Email: $Email" -ForegroundColor Yellow
Write-Host "Expiry: $ExpiryMinutes minutes" -ForegroundColor Yellow
Write-Host ""

# Validate username format
if ($Username -notmatch '^[a-z][a-z0-9._-]+$') {
    Write-Host "Invalid username format. Use lowercase letters, dots, hyphens." -ForegroundColor Red
    exit 1
}

# Validate email format
if ($Email -notmatch '^[\w.-]+@[\w.-]+\.\w+$') {
    Write-Host "Invalid email format." -ForegroundColor Red
    exit 1
}

Write-Host "✅ Input validation passed" -ForegroundColor Green

# Build SSH commands
$sshCommands = @"
sudo adduser --disabled-password --gecos "" $Username 2>/dev/null
sudo sacli --user $Username --key "type" --value "user_connect" UserPropPut
sudo sacli --user $Username --token_expire="$ExpiryMinutes" AddProfileToken
"@

Write-Host "🖥️ Connecting to VPN server..." -ForegroundColor Yellow

try {
    $output = ssh admin@$VpnServer $sshCommands 2>&1
    
    # Extract token URL
    $tokenUrl = ($output | Select-String "openvpn://").Line
    
    if ($tokenUrl) {
        Write-Host ""
        Write-Host " User onboarded successfully!" -ForegroundColor Green
        Write-Host ""
        Write-Host " Send this token URL to the employee:" -ForegroundColor Cyan
        Write-Host "$tokenUrl" -ForegroundColor White
        Write-Host ""
        Write-Host "Token expires in: $([math]::Round($ExpiryMinutes / 60, 1)) hours" -ForegroundColor Yellow
    } else {
        Write-Host " Failed to generate token. Check output:" -ForegroundColor Red
        Write-Host $output
    }
}
catch {
    Write-Host " Error: $_" -ForegroundColor Red
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan