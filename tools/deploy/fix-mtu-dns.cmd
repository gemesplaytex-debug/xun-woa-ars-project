@echo off
fltmc >nul 2>&1
if %errorlevel% neq 0 (
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)
echo === XunWifi Network Stack Optimizer (DNS + MTU + IPv4) ===
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$a = Get-NetAdapter | Where-Object { $_.InterfaceDescription -like '*WCN3950*' } | Select-Object -First 1; if (-not $a) { Write-Host 'WCN3950 adapter not found!'; exit 1 }; Write-Host ('Adapter: ' + $a.Name + ' (' + $a.Status + ')'); Set-DnsClientServerAddress -InterfaceIndex $a.ifIndex -ServerAddresses ('1.1.1.1','8.8.8.8'); Disable-NetAdapterBinding -Name $a.Name -ComponentID ms_tcpip6 -ErrorAction SilentlyContinue; netsh interface ipv4 set subinterface $a.ifIndex mtu=1380 store=persistent; Clear-DnsClientCache; Write-Host 'Testing HTTPS...'; curl.exe -4 -I --max-time 10 https://google.com"
echo.
pause
