param (
    [string] $do_what,
    [string] $path,
    [string] $lang
)    


$PATHES = @{
    "cppeasylib" = "godot/client/cppeasylib"
}

$env_path = ".env"

if (!(Test-Path $env_path)) {
    Write-Host "Error => .env file not found."
    exit 1
}

$env_data = @{}

$GDELANGTYPE = @("cpp", "rust")


function import_env()
{
    param([string]$_Path)

    $result = @{}

    return $result

}


Get-Content $env_path | ForEach-Object {
    $line = $_.Trim()
    if ($line -eq "" -or $line.StartsWith("#")){ return }

}


if ([string]::IsNullOrWhiteSpace($do_what)) {
    Write-Host "Error => what"
    exit 1
}


if ([string]::IsNullOrWhiteSpace($path)) {
    Write-Host "Error => empty path"
    exit 1
}


if ($do_what -eq "build" -and [string]::IsNullOrWhiteSpace($lang)){
    Write-Host "Error => Build tools not selected"
    exit 1
}


if (!(Test-Path $PATHES[$path] -PathType Container))
{
    Write-Host "Error => Module Directory does not Exist."
    exit 1
}


if ($GDELANGTYPE -contains $lang)
{
    Write-Host "Error => Build GDE Lang is Empty Or not Exist."
    exit 1
}


& chcp 65001
Push-Location $path

switch ($do_what) {
    "build" {
        if ($lang -eq "cpp")
        {
            & scons api_version=4.7 target=editor;
            & scons api_version=4.7 target=template_debug;
            & scons api_version=4.7 target=template_release;
        }
        elseif ($lang -eq "rust") {
            & cargo build
        } 

    }

    "open" {
        & code .
    }
}