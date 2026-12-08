# Syntax and prompt colours of the active theme; switch with `theme <name>`
source ~/.config/themes/current/fish.fish

# Follow theme switches in shells that are already open. Tide bakes some colours
# into functions at startup and reads others fresh on every prompt, so without
# this the prompt would mix both themes.
if status is-interactive
    set -g __theme_loaded (path resolve ~/.config/themes/current)

    function __theme_follow --on-event fish_prompt
        set -l current (path resolve ~/.config/themes/current)
        test "$current" = "$__theme_loaded"; and return
        set -g __theme_loaded $current

        source ~/.config/themes/current/fish.fish
        # What `tide reload` is meant to do, but it can't find this file on fish 4
        source $__fish_config_dir/functions/fish_prompt.fish
        # Render now, as Tide would otherwise show its last prompt, in the old
        # colours, until its background job finishes
        _tide_status=0 _tide_pipestatus=0 set -U _tide_prompt_$fish_pid (_tide_2_line_prompt)
        # Tide sets this when the variable above changes, to skip its next render
        set -e _tide_repaint
    end
end

if status is-interactive
    # Commands to run in interactive sessions can go here
end

set fish_greeting ""

# theme
set -g fish_prompt_pwd_dir_length 1
set -g theme_display_user yes
set -g theme_hide_hostname no
set -g theme_hostname always


# aliases
command -qv nvim && alias vim nvim

set -gx EDITOR nvim

fish_add_path ~/.asdf/bin
fish_add_path ~/.asdf/shims
source ~/.asdf/asdf.fish

fish_add_path ~/.local/share/nvim/mason/bin

## Add Go binaries and GOPATH/bin to PATH
fish_add_path /home/guilherme/go/bin
fish_add_path $GOPATH/bin
fish_add_path $GOPROXY/bin

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH

# uv
fish_add_path "/home/guilherme/.local/bin"

# pyenv (desativado: migrado para conda)
# Set PYENV_ROOT and add it to your PATH
# set -gx PYENV_ROOT $HOME/.pyenv
# fish_add_path $PYENV_ROOT/bin

# Initialize pyenv
# status is-interactive; and pyenv init - fish | source


# SOMENTE se você tiver o plugin pyenv-virtualenv instalado:
alias pps "pipenv shell"
alias ppr "pipenv run"

# julia    
set -gx PATH $PATH /home/guilherme/.juliaup/bin

# kimi-code
fish_add_path -g "/home/guilherme/.kimi-code/bin"



set -q GHCUP_INSTALL_BASE_PREFIX[1]; or set GHCUP_INSTALL_BASE_PREFIX $HOME ; set -gx PATH $HOME/.cabal/bin /home/guilherme/.ghcup/bin $PATH # ghcup-env

# BEGIN opam configuration
# This is useful if you're using opam as it adds:
#   - the correct directories to the PATH
#   - auto-completion for the opam binary
# This section can be safely removed at any time if needed.
test -r '/home/guilherme/.opam/opam-init/init.fish' && source '/home/guilherme/.opam/opam-init/init.fish' > /dev/null 2> /dev/null; or true
# END opam configuration

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
if test -f /home/guilherme/miniforge3/bin/conda
    eval /home/guilherme/miniforge3/bin/conda "shell.fish" "hook" $argv | source
else
    if test -f "/home/guilherme/miniforge3/etc/fish/conf.d/conda.fish"
        . "/home/guilherme/miniforge3/etc/fish/conf.d/conda.fish"
    else
        set -x PATH "/home/guilherme/miniforge3/bin" $PATH
    end
end
# <<< conda initialize <<<


# ativa automaticamente o env conda da pasta (environment.yml) ao entrar nela
function __conda_auto_env --on-variable PWD
    status is-interactive; or return
    test -f environment.yml; or return
    set -l name (string replace -r '^name:\s*' '' (grep -m1 '^name:' environment.yml))
    test -n "$name"; or return
    test "$CONDA_DEFAULT_ENV" = "$name"; or conda activate $name
end
