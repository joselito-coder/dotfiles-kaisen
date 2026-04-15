#Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Set the directory we want to store zinit and plugins
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

if [ ! -d "$ZINIT_HOME" ]; then

	mkdir -p "$(dirname $ZINIT_HOME)"
	git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

# source and load zinit
source "${ZINIT_HOME}/zinit.zsh"


zinit ice depth=1; zinit light romkatv/powerlevel10k

# Add zsh plugins
zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions
zinit light Aloxaf/fzf-tab

# Add in snippets
zinit snippet OMZP::git
zinit snippet OMZP::sudo
zinit snippet OMZP::archlinux
zinit snippet OMZP::command-not-found



# load completions
autoload -U compinit && compinit

zinit cdreplay -q


# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh


# Keybindings
bindkey -v

# History
HISTSIZE=69420
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
HISTDUP=erase

setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups
setopt extendedglob

# completion styling
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'
zstyle ':fzf-tab:complete:ls:*' fzf-preview 'ls --color $realpath'


# this is for rocm
export HSA_OVERRIDE_GFX_VERSION=10.3.0
export HSA_PATH=/opt/rocm/hsa
export HCC_HOME=/opt/rocm/hcc
export ROCM_PATH=/opt/rocm
export PATH=$PATH:/opt/rocm/bin:/opt/rocm/opencl/bin
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:/opt/rocm/lib:/opt/rocm/lib64

# aliases
alias ls='ls --color'
alias vim="nvim"
alias code="vscodium"
alias copy="xclip -i -selection clipboard "
alias fcp="rsync --info=progress2 -auvz"
alias open="xdg-open "
alias lxl="lxc list -c n,s,4,image.description:image"
alias aria="aria2c --max-concurrent-downloads=5 \
       --split=16 \
       --bt-max-peers=200 \
       --bt-request-peer-speed-limit=0 \
       --bt-enable-lpd=true \
       --seed-time=0 \
       --file-allocation=none \
       "
alias pm="pnpm"
alias yarn="pnpm"
alias nextapp="pnpm create next-app --js --import-alias '@/*' --app --src-dir --tailwind --eslint --turbopack "
alias mount="sudo mount -o allow_other"
alias dymp4="yt-dlp -f 'bv*[height=1080][ext=mp4]+ba[ext=m4a]/b[height=1080]' --merge-output-format mp4 "


export PATH=$PATH:$HOME/bin



preexec() {
  printf "\033]0;%s\007" "$1"
}


eval "$(fzf --zsh)"
eval "$(zoxide init --cmd cd zsh)"

# pyenv
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - zsh)"

# pnpm
export PNPM_HOME="${HOME}/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

# opencode
export PATH="${HOME}/.opencode/bin:$PATH"
export EDITOR=nvim
