@echo off
title Pit Boss - leave this window open
cd /d "%~dp0"
rem Only install packages that are MISSING. No --upgrade: Pit Boss, Ultron and Florio share this
rem Python, and two bots upgrading the same library at once broke the install (Dec 26, 2026).
rem To update libraries: stop ALL bots first, then run   py -m pip install --upgrade -r requirements.txt
py -c "import discord, anthropic, aiohttp, tzdata" 2>nul || (
    echo Installing missing libraries...
    py -m pip install --quiet -r requirements.txt
)
:loop
py pitboss_bot.py
echo.
echo Pit Boss stopped. Restarting in 30 seconds... (close this window to stop it for good)
timeout /t 30 /nobreak >nul
goto loop
