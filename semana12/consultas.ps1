<#
.SYNOPSIS
Seis consultas sobre datos.csv.
.DESCRIPTION
Filtra, proyecta, agrupa y agrega usando Where-Object, Select-Object,
Sort-Object, Group-Object y Measure-Object.
Autor: SAUL ELVIN HUANCA MARCA
Fecha: 2026-11-30
Uso: pwsh ./consultas.ps1 [-Csv <ruta>]
#>

param (
    [string]$Csv = "./datos.csv"
)

# Import-Csv devuelve todo como texto: Valor se convierte a entero al importar
$datos = Import-Csv $Csv | ForEach-Object {
    $_.Valor = [int]$_.Valor
    $_
}

Write-Output "=== Consultas sobre $Csv ==="
Write-Output "Filas leidas: $($datos.Count)"
Write-Output ""
