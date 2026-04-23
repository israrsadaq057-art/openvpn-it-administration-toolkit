# Bulk User Onboarding Script
# Edit the $users array below with your new employees

param(
    [string]$CsvPath
)

$users = @()

if ($CsvPath) {
    # Import from CSV
    $users = Import-Csv $CsvPath
} else {
    # Manual list - EDIT THESE
    $users = @(
        @{username="john.doe"; email="john.doe@