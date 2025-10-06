#Requires -RunAsAdministrator

#Citrix Removal interactive needed
Write-Host "Uninstalling Citrix"
cd "C:\Program Files (x86)\Citrix\Citrix Workspace 2405" 
./CWAInstaller.exe /uninstall /cleanup /silent
cd ~

#Removing Clipchamp
Write-Host "Uninstalling Clipchamp" 
Get-AppxPackage -allusers *Clipchamp* | Remove-AppxPackage

#Removing Cortana
Write-Host "Uninstalling Cortana" 
Get-AppxPackage -allusers Microsoft.549981C3F5F10 | Remove-AppxPackage

#Removing Mail and Calendar app
Write-Host "Uninstalling Mail and Calendar" 
Get-AppxPackage -allusers *windowscommunicationsapps* | Remove-AppxPackage

#Removing Solitaire Collection
Write-Host "Uninstalling Solitaire Collection" 
Get-AppxPackage -allusers *solitairecollection* | Remove-AppxPackage

#Removing Xbox Apps
Write-Host "Uninstalling XBOX Apps" 
Get-AppxPackage -allusers *Microsoft.GamingApp* | Remove-AppxPackage
Get-AppxPackage -allusers *Microsoft.xbox.tcui* | Remove-AppxPackage


