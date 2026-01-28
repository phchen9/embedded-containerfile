#requires -version 7

param([string]$tag="embedded-env", [string]$vol="", [bool]$keepid=$false)

try {
    if (-not(Get-Command "podman" -CommandType Application -ErrorAction SilentlyContinue)) {
        throw "Unable to find podman in your PATH"
    }

    "Running image $tag ..."

    $podmanParams = @()
    if ($vol -ne "") {
        if (-not(Test-Path "$vol" -pathType container)) {
            throw "The directory $vol is not found on host machine"
        }
        
        $podmanParams += "--volume"
        $podmanParams += "${vol}:/opt/shared"
    }

    if ($keepid) {
        $podmanParams += "--userns=keep-id"
    }

    $podmanParams += "-i", "-t"
    $podmanParams += "--rm"
    $podmanParams += "--volume", "mydata:/opt/mydata", "--volume", "C:/Users/phchen9/embedded-env-shared:/opt/win"

    & podman run $podmanParams $tag
} catch {
    "Error: $($Error[0])"
    exit 1
} 