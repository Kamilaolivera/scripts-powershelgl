$equipos = @("127.0.0.1", "192.168.1.1", "8.8.8.8", "192.168.1.250")
$contador = 0
Write-Host "Comprobando 4 equipos..."
foreach ($ip in $equipos) { 
    $ok = Test-Connection $ip -Count 1 -Quiet
    if ($ok) {
        Write-Host "$ip responde" -ForegroundColor Green
        $contador++
    } else {
        Write-Host "$ip no responde" -ForegroundColor Red
    }
}
Write-Host "Han respondido $contador de 4 equipos"