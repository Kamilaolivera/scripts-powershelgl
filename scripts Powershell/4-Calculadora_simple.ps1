$n1 = [int](Read-Host "Primero número")
$n2 = [int](Read-Host "Segundo número")

Write-Host "$n1 + $n2 = $($n1 + $n2)"
Write-Host "$n1 - $n2 = $($n1 - $n2)"
Write-Host "$n1 * $n2 = $($n1 * $n2)"
Write-Host "$n1 / $n2 = $([math]::Round($n1 / $n2, 2))"
Write-Host "Resto de $n1 / $n2 = $($n1 % $n2)"