@echo off
cd /d "%~dp0"
where flutter >nul 2>nul || (echo Flutter not found. Install Flutter and add it to PATH. & pause & exit /b 1)
call flutter create . || goto end
if exist test\widget_test.dart del test\widget_test.dart
call flutter pub get || goto end
call flutter run -d chrome
:end
pause
