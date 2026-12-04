param([switch] $PreviewOnly)

$ErrorActionPreference = "Stop"

Push-Location $PSScriptRoot
try {
    $python = "python"
    $venvPython = Join-Path $PSScriptRoot ".venv\Scripts\python.exe"
    if (Test-Path -LiteralPath $venvPython) {
        $python = $venvPython
    }

    & $python scripts/check_sources.py
    if ($LASTEXITCODE -ne 0) {
        throw "Markdown source checks failed."
    }

    & $python -m mkdocs build --clean --site-dir _site --strict
    if ($LASTEXITCODE -ne 0) {
        throw "MkDocs build failed."
    }

    if ($PreviewOnly) {
        Write-Host "Preview built in _site."
        return
    }

    Copy-Item -Path "_site\*" -Destination "." -Recurse -Force
    Write-Host "Blog site built and synchronized to the repository root."
}
finally {
    Pop-Location
}

