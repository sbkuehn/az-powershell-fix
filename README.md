# Remove Duplicate Az PowerShell Modules

Enterprise-ready PowerShell script to safely remove duplicate Az PowerShell module versions while keeping the newest installed version.

## Why this matters

Having multiple Az module versions installed can:
- Slow PowerShell startup
- Cause module import conflicts
- Produce unpredictable Az cmdlet behavior

This script fixes that safely and repeatably.

## Usage

```powershell
# Dry run
.\Remove-DuplicateAzModules.ps1 -WhatIf

# Execute cleanup
.\Remove-DuplicateAzModules.ps1
```

## Requirements
- PowerShell 7.x or Windows PowerShell 5.1
- PowerShellGet installed

## Author
Shannon Eldridge-Kuehn

## Date
2025-12-15

## License
MIT
