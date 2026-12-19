# EF-12 Tools - Windows ADB helper
# Uses Google's Platform Tools. Does not alter picture mode automatically.
[CmdletBinding()]
param(
    [string]$AdbPath,
    [string]$ApkPath = (Join-Path $PSScriptRoot '..\downloads\EF12-Tools-1.1.apk')
)

$ErrorActionPreference = 'Stop'

function Read-Endpoint([string]$Prompt) {
    while ($true) {
        $value = (Read-Host $Prompt).Trim()
        if ($value -match '^(\d{1,3}\.){3}\d{1,3}:\d{1,5}$') {
            $ip, $port = $value.Split(':')
            if ((@($ip.Split('.') | Where-Object { [int]$_ -gt 255 }).Count -eq 0) -and
                ([int]$port -ge 1) -and ([int]$port -le 65535)) {
                return $value
            }
        }
        Write-Host 'Enter the IPv4 address and port shown on the projector (e.g. 192.168.1.20:37123).'
    }
}

function Invoke-Adb {
    & $script:Adb @args
    if ($LASTEXITCODE -ne 0) {
        throw "ADB exited with code $LASTEXITCODE."
    }
}

try {
    if (-not $AdbPath) {
        $localAdb = Join-Path $PSScriptRoot '..\platform-tools\adb.exe'
        if (Test-Path -LiteralPath $localAdb -PathType Leaf) {
            $AdbPath = $localAdb
        } else {
            $command = Get-Command adb.exe -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
            if ($command) { $AdbPath = $command.Source }
            else { $AdbPath = (Read-Host 'Full path to the official Platform Tools adb.exe').Trim().Trim('"') }
        }
    }
    $script:Adb = (Resolve-Path -LiteralPath $AdbPath).ProviderPath
    if (-not (Test-Path -LiteralPath $script:Adb -PathType Leaf) -or
        [IO.Path]::GetFileName($script:Adb) -ine 'adb.exe') {
        throw 'Select adb.exe from the official Google Platform Tools package.'
    }

    Write-Host 'EF-12 Tools | Windows ADB helper'
    Write-Host 'Use the EF-12 itself on a trusted network. Enable Wireless debugging.'
    Write-Host 'Pairing and connection ports may be different.'
    $pair = Read-Host 'Pair this PC now? [y/N]'
    if ($pair -match '^(y|yes)$') {
        $pairEndpoint = Read-Endpoint 'Pairing screen IP:port'
        Invoke-Adb pair $pairEndpoint
    }

    $device = Read-Endpoint 'Wireless debugging main screen IP:port'
    Invoke-Adb connect $device
    $state = (& $script:Adb -s $device get-state | Out-String).Trim()
    if ($LASTEXITCODE -ne 0 -or $state -ne 'device') {
        throw 'The specified projector is not connected and authorized. Check both ports and pair again if needed.'
    }

    while ($true) {
        Write-Host ''
        Write-Host '1. Install / update EF-12 Tools APK'
        Write-Host '2. Open HDMI 1 picture menu (no APK required)'
        Write-Host '3. Open HDMI 2 picture menu (no APK required)'
        Write-Host '4. Launch installed EF-12 Tools'
        Write-Host '5. Uninstall EF-12 Tools'
        Write-Host '0. Disconnect and exit'
        $choice = (Read-Host 'Select an action').Trim()
        try {
            switch ($choice) {
                '1' {
                    $path = $ApkPath
                    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
                        $path = (Read-Host 'Full path to EF12-Tools-1.1.apk').Trim().Trim('"')
                    }
                    $path = (Resolve-Path -LiteralPath $path).ProviderPath
                    if (-not (Test-Path -LiteralPath $path -PathType Leaf) -or [IO.Path]::GetExtension($path) -ine '.apk') {
                        throw 'Select the APK downloaded from the EF-12 Tools project repository.'
                    }
                    Invoke-Adb -s $device install -r $path
                }
                '2' {
                    Invoke-Adb -s $device shell am start -n 'com.droidlogic.tv.extras/.pqsettings.PictureModeActivity' --ei tv_current_device_id 5
                    Write-Host 'On the EF-12, note the current mode, then choose game manually if available.'
                }
                '3' {
                    Invoke-Adb -s $device shell am start -n 'com.droidlogic.tv.extras/.pqsettings.PictureModeActivity' --ei tv_current_device_id 6
                    Write-Host 'On the EF-12, note the current mode, then choose game manually if available.'
                }
                '4' { Invoke-Adb -s $device shell am start -n 'local.ef12.tools/.Main' }
                '5' {
                    Write-Host 'Uninstalling the shortcut does not restore the projector picture mode.'
                    if ((Read-Host 'Uninstall EF-12 Tools? [y/N]') -match '^(y|yes)$') {
                        Invoke-Adb -s $device uninstall local.ef12.tools
                    }
                }
                '0' { break }
                default { Write-Host 'Choose 0 through 5.' }
            }
            if ($choice -eq '0') { break }
        } catch {
            Write-Warning $_.Exception.Message
        }
    }
    Invoke-Adb disconnect $device
    Write-Host 'Disable Wireless debugging on the projector when finished.'
} catch {
    Write-Error -ErrorAction Continue $_.Exception.Message
    exit 1
}
