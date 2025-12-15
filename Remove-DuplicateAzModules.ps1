<#
.SYNOPSIS
    Removes duplicate Az PowerShell module versions while retaining the newest installed version.

.DESCRIPTION
    This script detects multiple installed versions of Az PowerShell modules and safely removes
    older versions while preserving the latest version. Duplicate Az modules are a common cause
    of slow PowerShell startup times, module import conflicts, and unpredictable Az behavior
    in enterprise environments.

.AUTHOR
    Shannon Eldridge-Kuehn

.DATE
    2025-12-15

.NOTES
    Supports -WhatIf and -Confirm for safe execution.
#>

[CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
param ()

Write-Host "Scanning for duplicate Az PowerShell modules..." -ForegroundColor Cyan

$modules = Get-InstalledModule -Name Az.* -ErrorAction SilentlyContinue |
    Group-Object Name

foreach ($group in $modules) {
    if ($group.Count -gt 1) {
        $sorted = $group.Group | Sort-Object Version -Descending
        $keep = $sorted[0]
        $remove = $sorted | Select-Object -Skip 1

        Write-Host "`nModule: $($group.Name)" -ForegroundColor Yellow
        Write-Host "Keeping version: $($keep.Version)" -ForegroundColor Green

        foreach ($mod in $remove) {
            if ($PSCmdlet.ShouldProcess("$($mod.Name) $($mod.Version)", "Uninstall")) {
                Uninstall-Module -Name $mod.Name -RequiredVersion $mod.Version -Force
            }
        }
    }
}

Write-Host "`nAz module cleanup complete." -ForegroundColor Cyan
