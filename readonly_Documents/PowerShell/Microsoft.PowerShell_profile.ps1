$env:UV_PYTHON_DOWNLOADS = "manual"
$env:PATH = "$HOME\.local\bin;$env:PATH"

$env:EDITOR = "hx"

function Get-ConfigPath {
    param([Parameter(Mandatory)][string]$FileName)

    Join-Path $PSScriptRoot -ChildPath $FileName
}

# Tab completion menu
Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete

# Carapace
Set-PSReadLineOption -Colors @{ "Selection" = "`e[7m" }
carapace _carapace | Out-String | Invoke-Expression

# Integrations and completions
. (Get-ConfigPath "terminal.ps1")
. (Get-ConfigPath "dotnet.ps1")

# Functions
. (Get-ConfigPath "scrub.ps1")

function Convert-ScoopCacheUrl {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true, ValueFromPipeline = $true, Position = 0)]
        [string]$Url,

        [Parameter(Mandatory = $false)]
        [string]$AppName,

        [Parameter(Mandatory = $false)]
        [string]$Version
    )

    process {
        $sanitizedUrl = $Url -replace '[^\w\.\-]+', '_'

        if ($AppName -and $Version) {
            return "${AppName}#${Version}#${sanitizedUrl}"
        }
        else {
            return $sanitizedUrl
        }
    }
}
