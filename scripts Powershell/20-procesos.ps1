Get-Process | Sort-Object -Property WorkingSet -Descending | Select-Object -First 5 Name, ID, @{Name="Memoria (MB)"; Expression={[math]::Round($_.WorkingSet / 1MB, 1)}} | Format-Table -AutoSize

$total = (Get-Process | Measure-Object).Count
Write-Host "Procesos en ejecución: $total"