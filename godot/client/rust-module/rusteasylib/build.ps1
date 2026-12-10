$root = $PSScriptRoot

try {
    cargo build
    cargo build --release
    
    # 빌드 실패 확인
    if ($LASTEXITCODE -ne 0) {
        throw "Rust build failed."
    }
    
    $debug_path = Join-Path $root "target/debug/rusteasylib.dll"
    $release_path = Join-Path $root "target/release/rusteasylib.dll"
    
    $CopyDestination = Join-Path $root "../../bin/rusteasylib"
    $Release_Output = Join-Path $root "../../bin/rusteasylib/rusteasylib_release.dll"
    $Debug_Output = Join-Path $root "../../bin/rusteasylib/rusteasylib_debug.dll"
    
    New-Item -ItemType Directory -Path $CopyDestination -Force |
        Out-Null

    Copy-Item -Path $debug_path $Debug_Output -Force
    Copy-Item -Path $release_path $Release_Output -Force
}
catch
{
    Write-Error $_
    exit 1
}
finally
{
    Pop-Location
}