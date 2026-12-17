$carpeta = Join-Path $HOME "PracticasPS"
$archivo = Join-Path $carpeta "registro.txt"

if (-not (Test-Path $carpeta)) {
    New-Item -ItemType Directory -Path $carpeta | Out-Null
    Write-Host "La carpeta no existía. Carpeta creada en $carpeta"
}
else {
    Write-Host "La carpeta ya existe"
}

$usuario = $env:USER 
if (-not $usuario) { $usuario = $env:USERNAME }

$fecha = Get-Date -Format "dd/MM/yyyy HH:mm:ss"
$linea = "$fecha - Usuario: $usuario"

    Add-Content -Path $archivo -Value $linea
    Write-Host "Linea añadida al registro" 

    Write-Host "---Contenido de registro.txt---"
    Get-Content $archivo