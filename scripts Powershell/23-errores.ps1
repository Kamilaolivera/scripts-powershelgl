do {
    $a = Read-Host "Dividiendo (o 'salir')"
    if ($a -eq "salir") {
        Write-Host "Adiós"
        break
    }
    try {
        $b = Read-Host "Divisor"
        $num1 = [double]$a
        $num2 = [double]$b
        if ($num2 -eq 0) {
            throw "No se puede dividir entre cero."
        }
        Write-Host "Resultado: $($num1 / $num2)"
    }
    catch {
        Write-Host "Error: $($_.Exception.Message)"
        if ($_.Exception.Message -like "*Intent*" -or $_.Exception.Message -like "*convert*") {
            Write-Host "Error: lo que has escrito no es un número"
        }
    }
    finally {
        Write-Host "Fin del cálculo"
    }
} until ($a -eq "salir")