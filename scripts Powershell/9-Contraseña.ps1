$pass = Read-Host "Escribe una contraseña" $valida = $true

if ($pass.Length -lt 8) {
    Write-Host "- Le falta al menos un número"
    $valida = $false
}

if ($pass -notmatch "\d") {
    Write-Host "- Le falta al menos un número"
    $valida = $false
}

if ($pass -notmatch "[A-Z]") {
    Write-Host "- Le falta al menos una letra mayúscula"
    $valida = $false
}

if ($valida) {
    Write-Host "Contraseña válida" -ForegroundColor Green
} else {
    Write-Host "Contraseña NO válida"
}
