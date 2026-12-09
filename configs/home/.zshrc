# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000
# End of lines configured by zsh-newuser-install
eval "$(starship init zsh)"
export PATH="$HOME/.local/bin:$PATH"
export EDITOR="vim"
export VISUAL="vim"
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
alias ll='ls -l'

unset SSH_ASKPASS
export SSH_ASKPASS_REQUIRE=never


# Added by Antigravity CLI installer
export PATH="$HOME/.local/bin:$PATH"

# Android SDK configuration
export ANDROID_HOME="$HOME/Android/Sdk"
export ANDROID_SDK_ROOT="$ANDROID_HOME"
export PATH="$PATH:$ANDROID_HOME/platform-tools:$ANDROID_HOME/cmdline-tools/latest/bin"

# Machine-specific settings and secrets (API keys, tokens) go in ~/.zshrc.local.
# That file is never part of the configs repo.
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"

# Machine-local settings and secrets (API keys, tokens). Never committed:
# ~/.zshrc.local is not in the repo and is blocked by configs/.gitignore.
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"
