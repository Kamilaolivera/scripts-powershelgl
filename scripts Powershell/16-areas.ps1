function Get-AreaRectangulo {
    param(
        [double]$base, [double]$altura
    )
    return $base * $altura
}
function Get-AreaCirculo {
    param(
        [double]$radio
    )
    $area = [math]::PI * [math]::Pow($radio, 2)
    return [math]::Round($area, 2)
}

$base = [double](Read-Host "Base del rectángulo")
$altura = [double](Read-Host "Altura del rectángulo")
$radio = [double](Read-Host "Radio del círculo")

$areaRectangulo = Get-AreaRectangulo -Base $base -Altura $altura
$areaCirculo = Get-AreaCirculo -Radio $radio

Write-Host "Área del rectángulo: $areaRectangulo"
Write-Host "Área del círculo: $areaCirculo"
