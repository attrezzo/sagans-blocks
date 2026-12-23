@echo off
rem Drag a .scad file of this set onto this file. It exports the piece for the slicer into export\<file name>\.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0tools\export-block.ps1" %*
pause
