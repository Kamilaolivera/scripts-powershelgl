$num = [int](Read-Host "¿Qué tabla quieres?")

for ($i = 1; $i -le 10; $i++) {
    Write-Host "$num x $i = $($num * $i)"
}