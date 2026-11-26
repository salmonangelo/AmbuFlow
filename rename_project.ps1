# Rename project title across all files
$files = Get-ChildItem -Recurse -File -Include *.py,*.md,*.yml,*.yaml,*.json,*.txt,*.ts,*.tsx,*.js,*.jsx,*.html,*.css,*.sh,*.example,*.production

foreach ($file in $files) {
    try {
        $content = Get-Content $file.FullName -Raw -ErrorAction Stop
        if ($content -match 'AmbuFlow') {
            $newContent = $content -replace 'AmbuFlow', 'AmbuFlow'
            Set-Content -Path $file.FullName -Value $newContent -NoNewline
            Write-Host "Updated: $($file.FullName)"
        }
    }
    catch {
        Write-Host "Skipped: $($file.FullName) - $($_.Exception.Message)"
    }
}

Write-Host "`nRename complete!"