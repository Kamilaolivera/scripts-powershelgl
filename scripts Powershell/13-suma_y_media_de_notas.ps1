$notas = @(6, 8, 4, 9, 7) 

$suma = 0
$aprobadas = 0

foreach ($nota in $notas) {
    $suma += $nota
    if ($nota -ge 5) {
        $aprobadas++
    }
} 

$media = $suma / $notas.Count

Write-Host "Suma: $suma"
Write-Host "Media: $media"
Write-Host "Aprobadas: $aprobadas de $($notas.Count)"

$media = $notas | Measure-Object -Average -Maximum -Minimum
Write-Host "Comprobación con Measure-Object -> Media=$($media.Average), Máxima=$($media.Maximum), Mínima=$($media.Minimum)"