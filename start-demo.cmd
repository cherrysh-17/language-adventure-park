@echo off
setlocal
cd /d "%~dp0"
where npx >nul 2>nul
if errorlevel 1 (
  echo Install Node.js 20 or newer and restart this window.
  pause
  exit /b 1
)
where java >nul 2>nul
if errorlevel 1 (
  echo Install Java 21 and make sure java is available on PATH.
  pause
  exit /b 1
)
echo When "All emulators ready" appears, open http://127.0.0.1:5174/?demo=1
echo Keep this window open while testing. Press Ctrl+C when you finish.
if exist ".demo-data\firebase-export-metadata.json" (
  call npx --yes firebase-tools@15.2.1 emulators:start --non-interactive --project demo-language-park --only auth,firestore,hosting --import ".demo-data" --export-on-exit ".demo-data"
) else (
  call npx --yes firebase-tools@15.2.1 emulators:start --non-interactive --project demo-language-park --only auth,firestore,hosting --export-on-exit ".demo-data"
)
if errorlevel 1 pause
