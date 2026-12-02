# Lab M5 : installer la CA de SRC Corp et le proxy sur un poste Windows
# À lancer dans PowerShell en administrateur :
#   .\installer-ca-windows.ps1 -Certificat .\ca-src-corp.crt -Proxy 10.10.20.30
param(
  [Parameter(Mandatory = $true)][string]$Certificat,
  [string]$Proxy = "10.10.20.30"
)
certutil -addstore -f Root $Certificat
$cle = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Internet Settings"
Set-ItemProperty -Path $cle -Name ProxyServer -Value "$($Proxy):8080"
Set-ItemProperty -Path $cle -Name ProxyEnable -Value 1
Set-ItemProperty -Path $cle -Name ProxyOverride -Value "10.10.*;<local>"
Write-Output "CA installée dans les autorités racines et proxy $($Proxy):8080 activé."
Write-Output "Firefox utilise son propre magasin : importer la CA dans Paramètres, Certificats."
