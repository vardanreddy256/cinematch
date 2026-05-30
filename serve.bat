@echo off
REM Run CineMatch over http so real posters load WITHOUT any API key.
REM Double-click this file. It serves the folder and opens your browser.
cd /d "%~dp0"
set PORT=8000

where python >nul 2>nul && (
  echo Serving CineMatch at http://localhost:%PORT%  (press Ctrl+C to stop^)
  start "" http://localhost:%PORT%/index.html
  python -m http.server %PORT%
  goto :eof
)
where py >nul 2>nul && (
  echo Serving CineMatch at http://localhost:%PORT%  (press Ctrl+C to stop^)
  start "" http://localhost:%PORT%/index.html
  py -m http.server %PORT%
  goto :eof
)
where npx >nul 2>nul && (
  echo Serving CineMatch at http://localhost:%PORT%  (press Ctrl+C to stop^)
  start "" http://localhost:%PORT%/index.html
  npx --yes http-server -p %PORT%
  goto :eof
)

echo.
echo Could not find Python or Node on this PC.
echo Easiest fix: open index.html and click the "Posters" button to paste a free TMDB key.
echo (Posters then work even without a local server.)
echo.
pause
