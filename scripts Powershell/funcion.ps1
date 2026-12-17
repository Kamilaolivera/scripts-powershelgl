function Sumar {
    param (
        [int]$a,
        [int]$b

    ) 
    return $a + $b
}
$r = Sumar 4 6 
Write-Host "Resultado: $r"  # 10
