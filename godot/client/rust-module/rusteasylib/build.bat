@echo off

echo Building RustEasylib Editor

if not exist "bin" echo "bin파일이 존재하지 않습니다." exit 1

echo Building RustEasylib Release...

cargo build --release

echo Copying Release DLL...


copy /Y "target\release\rusteasylib.dll" "..\..\bin\rusteasylib\rusteasylib_release.dll"

echo Building RustEasylib Release...

cargo build

echo Copying Debug DLL...

copy /Y "target\debug\rusteasylib.dll" "..\..\bin\rusteasylib\rusteasylib_debug.dll"

echo Build Complete!
