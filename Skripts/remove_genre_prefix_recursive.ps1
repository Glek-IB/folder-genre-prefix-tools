# ===============================================
# Папка, где лежит сам скрипт
# ===============================================
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

# Родительская папка (в ней лежат "соседние" папки)
$parentDir = Split-Path -Parent $scriptDir

# ===============================================
# Рекурсивный обход всех папок, КРОМЕ папки со скриптом
# ===============================================
Get-ChildItem -Path $parentDir -Directory -Recurse | Where-Object {
    $_.FullName -notlike "$scriptDir*"
} | ForEach-Object {

    $folder = $_
    $oldName = $folder.Name

    # Проверяем, есть ли префикс вида "что-то ➢ "
    if ($oldName -match "^.+?\s➢\s+") {

        # Удаляем префикс
        $newName = $oldName -replace "^.+?\s➢\s+", ""

        Write-Host "Переименование: '$oldName' -> '$newName'"

        Rename-Item -Path $folder.FullName -NewName $newName
    }
}

