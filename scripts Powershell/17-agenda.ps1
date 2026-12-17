$agenda = @{
    "Ana" = "611223344"
    "Jorge" = "644556677"
    "Lucía" = "655667788"
    "Mario" = "677889900"
}

Write-Host "---AGENDA---"
foreach ($clave in $agenda.Keys) {
    Write-Host "$clave': $($agenda[$clave])"
}

$buscar = Read-Host "Buscar contacto"

if ($agenda.ContainsKey($buscar)) {
    Write-Host "$buscar': $($agenda[$buscar])"
    Write-Host "La agenda tiene $($agenda.Count) contactos"
}
else {
    Write-Host "$buscar no está en la agenda"
    $telefono = Read-Host "Teléfono de $buscar"
    $agenda[$buscar] = $telefono
    Write-Host "Contacto añadido. La agenda tiene $($agenda.Count) contactos"
}

