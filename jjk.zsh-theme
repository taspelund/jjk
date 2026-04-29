# vim:ft=zsh ts=2 sw=2 sts=2
#
# jjk: a minimal two-line oh-my-zsh theme with inline jj/git status.
#
# Layout:
#   user@host  ~/condensed/.../deepest/dir  jj:(xy abcdef trunk~3) status
#   ‣ <cursor>
#
# The second line is just the prompt char + space, so any pasted command
# can be copied without thinking about which line to grab.
#
# Requires the `jj-zsh-prompt` plugin (https://github.com/pinpox/jj-zsh-prompt)
# sourced in .zshrc with JJ_PROMPT_AUTO_SETUP=0 so it does not overwrite PROMPT:
#
#   export JJ_PROMPT_AUTO_SETUP=0
#   source ~/.zsh/jj-zsh-prompt/jj-zsh-prompt.plugin.zsh
#
# The plugin provides `prompt_jj`, which renders jj info inside jj repos and
# falls back to its own inline git status (branch, dirty *, ahead/behind) outside.

# --- prompt segments --------------------------------------------------------

prompt_context() {
  echo -n "%{%F{208}%}%n%{$reset_color%}@%{$fg[green]%}%m%{$reset_color%}"
}

# Path: home-relative, condensed to "…/last-3-components" when 5+ levels deep.
# The deepest directory is always shown in full.
prompt_dir() {
  echo -n "%{$fg[blue]%}%(5~|…/%3~|%~)%{$reset_color%}"
}

prompt_vcs() {
  # prompt_jj already emits a leading space and handles git fallback.
  (( $+functions[prompt_jj] )) && prompt_jj
}

prompt_status() {
  local -a symbols
  [[ $RETVAL -ne 0 ]] && symbols+="%{$fg[red]%}✕"
  [[ $UID -eq 0 ]]    && symbols+="%{$fg[yellow]%}⚡"
  [[ $(jobs -l | wc -l) -gt 0 ]] && symbols+="%{$fg[cyan]%}⚙"
  [[ -n "$symbols" ]] && echo -n " ${(j: :)symbols}%{$reset_color%}"
}

prompt_char() {
  if [[ $UID -eq 0 ]]; then
    echo -n "%{$fg[red]%}#%{$reset_color%}"
  else
    echo -n "›"
  fi
}

# --- main -------------------------------------------------------------------

build_prompt() {
  RETVAL=$?
  prompt_context
  echo -n " "
  prompt_dir
  prompt_vcs
  prompt_status
}

setopt prompt_subst

PROMPT='
%{%f%b%k%}$(build_prompt)
$(prompt_char) '
