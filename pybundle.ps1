# Step 1
curl.exe -L "https://www.nuget.org/api/v2/package/python/3.12.10" -o p.zip
mkdir p
tar xf p.zip -C p
mv p\tools python3
rm -R p
rm p.zip

# Step 2
mkdir python3/Scripts
python3\python.exe -m ensurepip

# Step 3
# To work around the problem that pip creates `.exe` files in the Scripts dir
# that depend on a hardcoded Python installation path,
# we are going to use a wrapper script for pip,
# that monkey-patches the behaviour of pip.

New-Item -ItemType Directory -Force -Path "pipw\scripts"

$content = @'
#!/usr/bin/python
import sys
import os

if __name__ == "__main__":
    from pip._vendor.distlib.scripts import ScriptMaker
    ScriptMaker.executable = r"python.exe"

    from pip._internal.cli.main import main
    sys.exit(main())
'@ | Set-Content -Path "pipw\scripts\pip.py" -Encoding UTF8

# Step 4
# Create pip.exe
New-Item -ItemType Directory -Force -Path "pipw\bin"

$pythonCode = @'
from pip._vendor.distlib.scripts import ScriptMaker
maker = ScriptMaker("pipw/scripts", "pipw/bin")
maker.executable = r"python.exe"
maker.make("pip.py")
'@
python3\python.exe -c $pythonCode

# Step 5
# call activate.bat
# where python
# where pip
$content = @'
@echo off
set PATH=%~dp0pipw\bin\;%~dp0python3\Scripts\;%~dp0python3\;%PATH%
PROMPT (pybundle) $P$G
'@
$content | Set-Content -Path "activate.cmd" -Encoding UTF8

# . ./activate.ps1
# Get-Command python | Format-List -Property Path
# Get-Command pip | Format-List -Property Path
$content = @'
$ScriptDir = (Split-Path -Parent $MyInvocation.MyCommand.Definition)
$Env:PATH = "$ScriptDir\pipw\bin;$ScriptDir\python3\Scripts;$ScriptDir\python3;$Env:PATH"
$env:VIRTUAL_ENV = "pybundle"
'@
$content | Set-Content -Path "activate.ps1" -Encoding UTF8


# Step 6
. ./activate.ps1

Write-Host "🎉 You are now in the (pybundle) virtual environment."
