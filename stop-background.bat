@echo off
powershell -NoProfile -Command "Get-CimInstance Win32_Process -Filter \"Name='node.exe'\" | Where-Object { $_.CommandLine -like '*live-trader.mjs*' } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force; Write-Host ('已停止背景模擬盤 PID: ' + $_.ProcessId) }"
pause
