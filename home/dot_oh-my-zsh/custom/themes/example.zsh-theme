# Put your custom themes in this folder.
# See: https://github.com/ohmyzsh/ohmyzsh/wiki/Customization#overriding-and-adding-themes
#
# Example:
ZSH_THEME_GIT_PROMPT_PREFIX="%B%F{#ff4444}git:(%F{#ff4444}"
ZSH_THEME_GIT_PROMPT_SUFFIX="%F{#ff4444})%f%b "
ZSH_THEME_GIT_PROMPT_DIRTY=""
ZSH_THEME_GIT_PROMPT_CLEAN=""
# kube_ps1 comes from the kube-ps1 plugin, which is only enabled on work machines
_kube_ps1_if_loaded() { (( $+functions[kube_ps1] )) && kube_ps1 }
PROMPT='$(_kube_ps1_if_loaded)%B%F{#1166ff} %B%F{#ff4444}%n@%m%f %B%F{#1166ff}%~%f $(git_prompt_info)%B%F{white}$ %f%b '

