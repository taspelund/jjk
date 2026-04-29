# Plugin-manager entrypoint for jjk.
# Loads the theme regardless of whether the user has oh-my-zsh installed.
#
# Expects `prompt_jj` to be available (provided by jj-zsh-prompt). Declare
# zsh-async and jj-zsh-prompt as dependencies in your plugin manager so they
# load before this one. See README.md.

source ${0:A:h}/jjk.zsh-theme
