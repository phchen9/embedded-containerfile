#requires -version 7

param([string]$path = "debian-trixie", [string]$tag = "embedded-env", [bool]$proxy = $false)

try {
    if (-not(Test-Path "$path" -pathType container)) { throw "The path to container file folder '$path' doesn't exist" }

    "Changing Directory to $path ..."

    Push-Location -Path $path

    if (-not(Get-Command "podman" -CommandType Application -ErrorAction SilentlyContinue)) {
        "Unable to find podman in your PATH"
        exit 1
    }

    "Building Container $tag ..."

    if ($proxy) {
        # $User = [Environment]::UserName
        # $PWord = Read-Host -Prompt 'Enter Your Password' -AsSecureString
        # $plainPword = ConvertFrom-SecureString -SecureString $PWord -AsPlainText
        # $NuProxy = "http://${User}:${plainPword}@10.254.239.51:8080"
        # podman build -t $tag --env http_proxy=${NuProxy} --env https_proxy=${NuProxy} .
        "Not Supported"
    } else {
        podman build -t $tag .
    }

    Pop-Location
} catch {
    "Error: $($Error[0])"
    exit 1
}