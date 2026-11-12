function zsh_prompt {
    Write-Host "[+] Setting up ZSH prompt..."
    cp -rvf ../Resources/zshrc ~/.zshrc
    Write-Host "[+] Done!"
}
zsh_prompt
