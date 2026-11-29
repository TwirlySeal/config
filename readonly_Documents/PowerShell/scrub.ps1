function Scrub-HomePath {
    param (
        [Parameter(Mandatory=$true, ValueFromPipeline=$true)]
        [AllowEmptyString()]
        [string[]]$InputObject
    )

    begin {
        $pattern = $HOME -replace '\\|/', '[/\\]'
    }

    process {
        foreach ($line in $InputObject) {
            $line -replace $pattern, '~'
        }
    }
}

function Scrub-WorkingPath {
    param (
        [Parameter(Mandatory=$true, ValueFromPipeline=$true)]
        [AllowEmptyString()]
        [string[]]$InputObject
    )

    begin {
        $currentPath = $ExecutionContext.SessionState.Path.CurrentLocation.Path
        $pattern = $currentPath -replace '\\|/', '[/\\]'
    }

    process {
        foreach ($line in $InputObject) {
            $line -replace $pattern, '.'
        }
    }
}

function Strip-DoubleSlashes {
    param (
        [Parameter(Mandatory=$true, ValueFromPipeline=$true)]
        [AllowEmptyString()]
        [string[]]$InputObject
    )

    process {
        foreach ($line in $InputObject) {
            $line.Replace("\\", "\")
        }
    }
}

function Strip-EscapeSequences {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true, ValueFromPipeline = $true)]
        [AllowEmptyString()]
        [string[]]$InputObject
    )

    process {
        foreach ($line in $InputObject) {
            $line -replace "`e\[[0-9;]*[a-zA-Z]", ""
        }
    }
}
