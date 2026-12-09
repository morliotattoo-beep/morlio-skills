# Copia todas las skills de este repo a %USERPROFILE%\.claude\skills (uso global en Claude Code, Windows)
Set-Location $PSScriptRoot
$dest = Join-Path $HOME ".claude\skills"
New-Item -ItemType Directory -Force -Path $dest | Out-Null
Copy-Item -Recurse -Force -Path "skills\*" -Destination $dest
Write-Host "Skills instaladas en $dest"
