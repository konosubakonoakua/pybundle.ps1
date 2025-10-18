# How to Use the Python Environment Setup Script (pybundle.ps1)

This guide explains how to use the `pybundle.ps1` PowerShell script to set up a self - contained Python environment on Windows.

## Prerequisites
Before using this script, ensure you have the following installed on your Windows system:
- **PowerShell**: This script is designed to run in PowerShell. PowerShell comes pre - installed on most Windows systems.
- **`curl`**: Required to download Python from NuGet. It's usually available in modern Windows systems.
- **`tar`**: Needed to extract the downloaded Python package. It's available in Windows Subsystem for Linux (WSL) or can be installed via tools like Git for Windows.

## Step - by - Step Usage

### 1. Download the Script
First, obtain the `pybundle.ps1` script. You can copy the script content from the provided source and save it to a file named `pybundle.ps1` in your desired directory. For example, you can save it in `d:\vm\vmshared\win\laccs\windows_vs2022_x86_64_python312_v1.3.4_release\LACCS\`.

### 2. Open PowerShell
- Search for `PowerShell` in the Windows Start menu.
- Right - click on `Windows PowerShell` and select `Run as administrator`. Running as administrator might be necessary to create directories and install files.

### 3. Navigate to the Script Directory
Use the `cd` command to navigate to the directory where you saved the `pybundle.ps1` script. For example:


```powershell
cd somewhere
```

### 4. Run the Script
Execute the `pybundle.ps1` script in PowerShell. You can run the script using the following command:

```powershell
\pybundle.ps1
```

## Post - Setup Verification
After the script finishes running, you can verify that the Python environment is set up correctly by checking the Python and pip commands:

```powershell
python --version
pip --version
```

## Troubleshooting

### `curl` Not Found
If you get an error saying `curl` is not found, you can try one of the following solutions:
- **Install Git for Windows**: Git for Windows includes `curl`. Download and install it from the [official Git website](https://git-scm.com/download/win).
- **Use `Invoke-WebRequest` instead**: Replace the `curl.exe` command in the script with `Invoke-WebRequest`.

### `tar` Not Found
If `tar` is not available, you can:
- **Install Git for Windows**: It comes with `tar`. Install it from the [official Git website](https://git-scm.com/download/win).
- **Use Windows Subsystem for Linux (WSL)**: Enable WSL and install a Linux distribution from the Microsoft Store. Then you can use the `tar` command within the WSL environment.

### Python or Pip Not Working
If Python or pip commands are not working after running the script, ensure that:
- The `activate.ps1` or `activate.cmd` script has been run successfully.
- The `PATH` environment variable has been updated correctly. You can check the `PATH` variable using `echo $Env:PATH` in PowerShell or `echo %PATH%` in Command Prompt.

## Notes
- This setup creates a self - contained Python environment. You can move the entire directory to another location on the same machine, and the environment should still work.
- The `pip` wrapper (`pipw`) is used to avoid hard - coded Python paths in the generated `.exe` files.
- Running the script might take a few minutes as it needs to download and extract the Python package.
