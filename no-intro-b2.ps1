# no-intro-b2.ps1
# Убирает стартовые заставки Borderlands 2 / Borderlands: The Pre-Sequel.
# Removes Borderlands 2 / Borderlands: The Pre-Sequel startup intro videos.
#
# Usage:
#   .\no-intro-b2.ps1           # убрать заставки / remove intro videos
#   .\no-intro-b2.ps1 -Restore  # вернуть как было / restore backup
#
# Как это работает / How it works:
# The game ignores the classic "StartupMovies.txt" trick and reads the movie
# list from [FullScreenMovie] in WillowEngine.ini. This script strips the
# "StartupMovies=" lines from the user config (and can restore them).

param(
    [switch]$Restore
)

$ErrorActionPreference = 'Stop'

$targets = @(
    "$env:USERPROFILE\Documents\My Games\Borderlands 2\WillowGame\Config\WillowEngine.ini",
    "$env:USERPROFILE\Documents\My Games\Borderlands The Pre-Sequel\WillowGame\Config\WillowEngine.ini"
) | Where-Object { Test-Path $_ }

if (-not $targets) {
    Write-Error 'WillowEngine.ini не найден. Запустите игру хотя бы один раз, чтобы конфиг создался.'
}

$gameProcesses = @('Borderlands2', 'BorderlandsPreSequel') | Where-Object { Get-Process -Name $_ -ErrorAction SilentlyContinue }
if ($gameProcesses) {
    Write-Error "Игра запущена ($($gameProcesses -join ', ')). Закройте её и повторите."
}

foreach ($ini in $targets) {
    $bak = "$ini.no-intro-bak"

    if ($Restore) {
        if (Test-Path $bak) {
            Copy-Item $bak $ini -Force
            Remove-Item $bak -Force
            Write-Host "Восстановлено из бэкапа: $ini" -ForegroundColor Green
        }
        else {
            Write-Warning "Бэкап не найден, пропускаю: $bak"
        }
        continue
    }

    Copy-Item $ini $bak -Force
    $lines = Get-Content $ini
    $kept  = $lines | Where-Object { $_ -notmatch '^\s*StartupMovies=' }
    Set-Content -Path $ini -Value $kept -Encoding ASCII

    $removed = ($lines.Count - $kept.Count)
    Write-Host ("{0}: удалено строк StartupMovies: {1}" -f $ini, $removed) -ForegroundColor Green
}

if (-not $Restore) {
    Write-Host ''
    Write-Host 'Готово! Заставки убраны, игра стартует сразу в главное меню.' -ForegroundColor Cyan
    Write-Host 'Вернуть заставки: .\no-intro-b2.ps1 -Restore'
}
