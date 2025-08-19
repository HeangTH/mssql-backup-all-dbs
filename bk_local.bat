For /f "tokens=2-4 delims=/ " %%a in ('date /t') do (set mydate=%%c%%a%%b)
> E:\Logs\SQL.log "C:\Program Files\Microsoft SQL Server\Client SDK\ODBC\130\Tools\Binn\sqlcmd.exe" -b -i E:\bk_local.sql
>> E:\Logs\SQL.log "C:\Program Files\7-Zip\7z.exe" a -tzip -mx7 -sdel E:\Backup\%mydate%.zip E:\Backup\*.bak
>> E:\Logs\SQL.log ForFiles /p "E:\Backup" /s /d -30 /c "cmd /c del/q @path"
>> E:\Logs\SQL.log "C:\Windows\System32\Robocopy.exe" E:\Backup "\\192.168.0.110\csmilebk\Backup" %mydate%.zip
>> E:\Logs\SQL.log echo %ERRORLEVEL%
REM IF %ERRORLEVEL% EQU 1 (>> E:\Logs\SQL.log ForFiles /p "E:\Backup" /s /d -30 /c "cmd /c del/q @path")

REM >> E:\Logs\SQL.log copy e:\Backup\%mydate%.zip f:\Backup
REM >> E:\Logs\SQL.log %SystemRoot%\system32\net.exe use Z: "\\192.168.0.110\csmilebk" /persistent:no
REM >> E:\Logs\SQL.log copy e:\Backup\%mydate%.zip z:\Backup
