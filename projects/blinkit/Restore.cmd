@echo off
setlocal
pushd "%~dp0" || exit /b 1
if exist "Blinkit_Complete.pbix" goto exists
if not exist "Blinkit.pbix.001" goto failed
if not exist "Blinkit.pbix.002" goto failed
copy /b "Blinkit.pbix.001"+"Blinkit.pbix.002" "Blinkit_Complete.pbix" >nul || goto failed
powershell.exe -NoProfile -Command "if ((Get-FileHash -LiteralPath './Blinkit_Complete.pbix' -Algorithm SHA256).Hash -ne '5c75d22ab9caba6d46b1b632cfea9979ba3ac1db0fdf8ea173ecef1f3b7a57d3') {exit 1}" || goto failed
echo Verified. Open Blinkit_Complete.pbix in Power BI Desktop.
goto done
:exists
echo File already exists. No changes made.
goto done
:failed
echo Could not restore or verify the file. Check both parts in a fresh folder.
popd
pause
exit /b 1
:done
popd
pause
