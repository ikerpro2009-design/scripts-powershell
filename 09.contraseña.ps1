$contrasena = Read-Host "Escribe una contraseña"
[bool]$valida = $true

if ($contrasena.Length -lt 8) {
    Write-Host "- La contraseña debe tener al menos 8 caracteres"
    $valida = $false
}

if ($contrasena -notmatch "\d") {
    Write-Host "- Le falta al menos un número"
    $valida = $false
}

if ($contrasena -cnotmatch "[A-Z]") {
    Write-Host "- Le falta al menos una letra mayúscula"
    $valida = $false
}

if ($valida) {
    Write-Host "Contraseña válida" -ForegroundColor Green
}
else {
    Write-Host "Contraseña NO válida" -ForegroundColor Red
}