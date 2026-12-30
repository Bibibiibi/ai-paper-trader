@echo off
powershell -NoProfile -Command "$dir = (Get-Item '%~dp0').FullName.TrimEnd('\'); $si = New-CimInstance -ClassName Win32_ProcessStartup -Property @{ ShowWindow = [uint16]0 } -ClientOnly; Invoke-CimMethod -ClassName Win32_Process -MethodName Create -Arguments @{ CommandLine = ('cmd.exe /c \"cd /d \"' + $dir + '\" && node live-trader.mjs >> \"' + $dir + '\trader.log\" 2>> \"' + $dir + '\trader-err.log\"\"'); CurrentDirectory = $dir; ProcessStartupInformation = $si } | Out-Null"
echo 已在 Windows 背景啟動模擬盤（無黑視窗）。
timeout /t 2 >nul
