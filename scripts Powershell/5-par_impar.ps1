$n = [int](Read-Host "Escribe un número")

if ($n % 2 -eq 0) {
    Write-Host "El número $n es PAR"
} else {
    Write-Host "El número $n es IMPAR"
}