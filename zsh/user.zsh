#  Startup
# Commands to execute on startup (before the prompt is shown)
# Check if the interactive shell option is set
if [[ $- == *i* ]]; then
    # This is a good place to load graphic/ascii art, display system information, etc.
    if command -v pokego >/dev/null; then
        pokego --no-title -r 1,3,6
    elif command -v pokemon-colorscripts >/dev/null; then
        pokemon-colorscripts --no-title -r 1,3,6
    elif command -v fastfetch >/dev/null; then
        fastfetch --logo none  # solo especificaciones, sin imagen
    fi
fi

#   Overrides
# HYDE_ZSH_NO_PLUGINS=1 # Set to 1 to disable loading of oh-my-zsh plugins, useful if you want to use your zsh plugins system
unset HYDE_ZSH_PROMPT # Disable HyDE's starship prompt — usando Powerlevel10k via OMZ
# HYDE_ZSH_COMPINIT_CHECK=1 # Set 24 (hours) per compinit security check // lessens startup time
# HYDE_ZSH_OMZ_DEFER=1 # Set to 1 to defer loading of oh-my-zsh plugins ONLY if prompt is already loaded

ZSH_THEME="powerlevel10k/powerlevel10k"

if [[ ${HYDE_ZSH_NO_PLUGINS} != "1" ]]; then
    #  OMZ Plugins
    # manually add your oh-my-zsh plugins here
    plugins=(
        "sudo"
    )
fi

#  Powerlevel10k
# El .zshrc de HyDE no carga .p10k.zsh: sin esto, en una instalación nueva p10k
# no encuentra config, lanza el asistente y pisa la nuestra. Se carga aquí
# (antes que oh-my-zsh); p10k admite que la config vaya antes que el tema.
[[ -r "${ZDOTDIR:-$HOME/.config/zsh}/.p10k.zsh" ]] && source "${ZDOTDIR:-$HOME/.config/zsh}/.p10k.zsh"
