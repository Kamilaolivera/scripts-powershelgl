$nombres = @("Ana", "Bruno", "Alicia", "Carlos", "Andres")
Set-Content -Path "nombres.txt" -Value $nombres

$lineas = Get-Content -Path "nombres.txt"

$contador = 1 
foreach ($linea in $lineas) {
    Write-Host "${contador}. $linea"
    $contador++
}

$totalLineas = $lineas.Count
$nombresA = @($lineas | Where-Object { $_ -like "A*" }).Count

Write-Host "El archivo tiene $totalLineas líneas" 
Write-Host "Nombres que empiezan por A: $nombresA"