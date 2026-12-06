param (
    [string] $path,
    [string] $lang
)    

function import_env()
{
    param(
        [string]$Path
    )

    $_result = @{}

    if (!(Test-Path $Path)) {
        throw "Env file not found: $Path"
    }

    Get-Content $Path | ForEach-Object {
        $line = $_.Trim()

        if ($line -eq "" -or $line.StartsWith("#")) {
            return
        }

        $key, $value = $line -split "=", 2

        $_result[$key.Trim()] = $value.Trim()
    }

    return $_result
}


$PATHES = @{
    "cppeasylib" = "C://Users/ssh/Documents/GitHub/blade-and-blood/godot/client/cpp-module/cppeasylib"
    "rusteasylib" = "C://Users/ssh/Documents/GitHub/blade-and-blood/godot/client/rust-module/rusteasylib"
}


$env_path = ".env"

if (!(Test-Path $env_path)) {
    Write-Host "Error => .env file not found."
    exit 1
}


$GDELANGTYPE = @("cpp", "rust")


if ([string]::IsNullOrWhiteSpace($path)) {
    Write-Host "Error => empty path"
    exit 1
}


$project_path=$PATHES[$path]


if (!(Test-Path $PATHES[$path] -PathType Container))
{
    Write-Host "Error => Module Directory does not Exist."
    exit 1
}


if (!($lang -in $GDELANGTYPE))
{
    Write-Host "Error => Build GDE Lang is empty or not exist."
    exit 1
}


& chcp 65001
& Push-Location $project_path

if ($lang -eq "cpp")
{
    & scons api_version=4.7 target=editor;
    & scons api_version=4.7 target=template_debug;
    & scons api_version=4.7 target=template_release;

    Pop-Location
}
elseif ($lang -eq "rust") {
    & ./build.bat

    Pop-Location
} 

