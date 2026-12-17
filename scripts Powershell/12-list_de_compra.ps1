$lista = @("leche", "pan", "huevos", "arroz", "tomates")

Write-Host "Hay $($lista.Count) productos"
Write-Host "Primero: $($lista[0])"
Write-Host "Último: $($lista[-1])"

$contador = 1
foreach ($producto in $lista) {
    Write-Host "$contador. $producto"
    $contador++
}

$nuevo = Read-Host "Añade un producto" 
 $lista += $nuevo

Write-Host "Ahora hay $($lista.Count) productos"

