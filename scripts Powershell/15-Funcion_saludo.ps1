function Saludar { 
    param(
        [string]$nombre, [int]$Hora 
    )
    if ($Hora -ge 6 -and $Hora -le 13) {
        Write-Host "Buenos días $nombre"
    } elseif ($Hora -ge 14 -and $Hora -le 20) {
        Write-Host "Buenas tardes $nombre"
    } 
    else {
        Write-Host "Buenas noches $nombre   "
    }
}

Saludar -nombre "Ana" -Hora 9
Saludar -nombre "Lucía" -Hora 16
Saludar -nombre "Marta" -Hora 22

$hora_actual = (Get-Date).Hour
Saludar -nombre "Pablo" -Hora $hora_actual