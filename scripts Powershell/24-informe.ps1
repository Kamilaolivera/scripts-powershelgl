param(
    [string]$Carpeta = $HOME,
    [int]$Cantidad = 10
)
$fecha = Get-Date -Format "yyyy-MM-dd"
$csv = Join-Path $Carpeta "procesos_$fecha.csv"
$txt = Join-Path $Carpeta "resumen_$fecha.txt"
Get-Process |
Sort-Object CPU -Descending |
Select-Object -First $Cantidad Name, Id, CPU,
@{n="MemoriaMB";e={[math]::Round($_.WorkingSet/1MB,1)}} |
Export-Csv $csv -NoTypeInformation
$equipo = [Environment]::MachineName
$usuario = $env:USER
if (-not $usuario) { $usuario = $env:USERNAME }
$version = $PSVersionTable.PSVersion.ToString()
$total = (Get-Process).Count
$resumen = @"
Equipo: $equipo
Usuario: $usuario
Fecha: $fecha
Version PowerShell: $version
Procesos totales: $total
"@
$resumen | Out-File $txt
Write-Host "Informe creado:"
Write-Host "  $csv"
Write-Host "  $txt"