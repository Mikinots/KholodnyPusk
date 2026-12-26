@echo off
chcp 65001 >nul
cd /d "%~dp0"
if not exist "game\part3" (
  echo Сначала распакуйте весь архив, потом запустите этот файл из папки.
  pause
  exit /b 1
)
echo Собираю игру, это займёт несколько секунд...
copy /b /y game\part1+game\part2+game\part3 KholodnyPusk.exe >nul
set SIZE=0
for %%F in (KholodnyPusk.exe) do set SIZE=%%~zF
if not "%SIZE%"=="297530656" (
  echo Файл собрался не полностью. Проверьте место на диске, закройте игру и скачайте архив заново.
  pause
  exit /b 1
)
echo Готово: KholodnyPusk.exe
start "" KholodnyPusk.exe
