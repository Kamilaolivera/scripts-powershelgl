$secreto = Get-Random -Minimum 1 -Maximum 21
$intentos = 0
$acertado = $false

Write-Host "He pensado un número entre 1 y 20. ¡Adivínalo!"

do {
    $intento = [int](Read-Host "Tu intento")
    $intentos++
    if ($intento -lt $secreto) {
        Write-Host "Es mayor."
    }
    elseif ($intento -gt $secreto) {
        Write-Host "Es menor."
    }
    else {
        $acertado = $true
    }
} until ($acertado)
Write-Host "¡Correcto! Lo has adivinado en $intentos intentos."
