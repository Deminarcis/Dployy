if (get-command brew) {
    Write-Host " [+] Brew installed, continuing"
}
else {
    Write-Host "This script relies on brew. please install that and try again"
    break
}

function ins_container {
    brew install --cask container
}
ins_container