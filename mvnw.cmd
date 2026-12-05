@echo off
setlocal
set ROOT=%~dp0
if not exist "%ROOT%target\classes" mkdir "%ROOT%target\classes"
if exist "%ROOT%target" rmdir /s /q "%ROOT%target"
mkdir "%ROOT%target\classes"
mkdir "%ROOT%target\test-classes"
javac --release 17 -d "%ROOT%target\classes" "%ROOT%src\main\java\ma\tp\App.java"
if errorlevel 1 exit /b 1
javac --release 17 -cp "%ROOT%target\classes" -d "%ROOT%target\test-classes" "%ROOT%src\test\java\ma\tp\AppTest.java"
if errorlevel 1 exit /b 1
java -cp "%ROOT%target\classes;%ROOT%target\test-classes" ma.tp.AppTest
if errorlevel 1 exit /b 1
java -cp "%ROOT%target\classes" ma.tp.App
