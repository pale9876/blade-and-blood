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

$current_dir = Get-Location

$PATHES = @{
    "cppeasylib" = "godot/client/cpp-module/cppeasylib"
    "rusteasylib" = "godot/client/rust-module/rusteasylib"
}

# is CPP Exist


$GDELANGTYPE = @("cpp", "rust")


if ([string]::IsNullOrWhiteSpace($path)) {
    Write-Host "Error => empty path"
    exit 1
}


$project_path= Join-Path $current_dir $PATHES[$path]


if (!(Test-Path $project_path -PathType Container))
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

    if (!(Test-Path -Path (Join-Path $project_path "godot-cpp"))) {
        
        Write-Host "Warning => godot-cpp does not exist"
        &git clone "https://github.com/godotengine/godot-cpp.git"
    }

    & scons api_version=4.7 target=editor;
    & scons api_version=4.7 target=template_debug;
    & scons api_version=4.7 target=template_release;

    Pop-Location
}
elseif ($lang -eq "rust") {
    & ./build.bat

    Pop-Location
} 

