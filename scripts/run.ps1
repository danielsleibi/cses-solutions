param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string] $SourceFile,

    [Alias('t')]
    [int] $TestNumber
)

$ErrorActionPreference = 'Stop'

$resolvedSource = (Resolve-Path -LiteralPath $SourceFile).Path
$testDirectory = Join-Path (Join-Path (Split-Path -Parent $PSScriptRoot) 'tests') `
    ([System.IO.Path]::GetFileNameWithoutExtension($resolvedSource))
$executable = Join-Path ([System.IO.Path]::GetTempPath()) `
    "cses-run-$([guid]::NewGuid().ToString('N')).exe"

try {
    & g++ $resolvedSource -o $executable
    if ($LASTEXITCODE -ne 0) {
        throw "Compilation failed with exit code $LASTEXITCODE."
    }

    if ($PSBoundParameters.ContainsKey('TestNumber')) {
        if ($TestNumber -lt 1) {
            throw 'Test number must be a positive integer.'
        }

        $inputFile = Join-Path $testDirectory "$TestNumber.in"
        if (-not (Test-Path -LiteralPath $inputFile -PathType Leaf)) {
            throw "Test input not found: $inputFile"
        }

        $process = Start-Process -FilePath $executable `
            -RedirectStandardInput $inputFile -NoNewWindow -Wait -PassThru
        $exitCode = $process.ExitCode
    }
    else {
        & $executable
        $exitCode = $LASTEXITCODE
    }
}
finally {
    if (Test-Path -LiteralPath $executable) {
        Remove-Item -LiteralPath $executable
    }
}

exit $exitCode
