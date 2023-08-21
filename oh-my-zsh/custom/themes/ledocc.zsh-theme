#!/usr/bin/env zsh

#base on robbyrussell theme


local ob="%{$reset_color%}["
local cb="%{$reset_color%}]"

local check_mark=✓
local heavy_check_mark=✔
local check=$check_mark
local ballot_mark=✗
local heavy_ballot_mark=✘
local ballot=$heavy_ballot_mark

local last_cmd_status="${ob}%(?:%{$fg[green]%}${check}:%{$fg[red]%}${ballot})${cb}"
local user_host="${ob}%{$fg[blue]%}%n%{$fg[yellow]%}@%{$fg[blue]%}%m${cb}"
local date="${ob}%{$fg[magenta]%}%D{%a %d %b} %D{%I:%M:%S%P}${cb}"
local current_path="${ob}%{$fg[green]%}%~${cb}"

PROMPT='${last_cmd_status}─'
if (( $+functions[virtualenv_prompt_info] )); then
  PROMPT+='$(virtualenv_prompt_info)'
fi
PROMPT+='${user_host}─${date}'

if [[ -z "${LEDOCC__OH_MY_ZSH_THEME__DISABLE_GIT_IN_PROMPT}" ]]
then
    PROMPT+='$(git_prompt_info)'
fi
PROMPT+='
╰───${current_path}%{$reset_color%} %# '


local git_cb="%{$fg[blue]%})"
ZSH_THEME_GIT_PROMPT_PREFIX="─${ob}%{$fg[blue]%}git:(%{$fg[red]%}"
ZSH_THEME_GIT_PROMPT_SUFFIX="${cb}%{$reset_color%}"
ZSH_THEME_GIT_PROMPT_DIRTY="${git_cb} %{$fg[red]%}${ballot}"
ZSH_THEME_GIT_PROMPT_CLEAN="${git_cb} %{$fg[green]%}${check}"
ZSH_THEME_GIT_PROMPT_ADDED="${git_cb} %{$fg[yellow]%}✚"
ZSH_THEME_GIT_PROMPT_MODIFIED="${git_cb} %{$fg[yellow]%}✹"
ZSH_THEME_GIT_PROMPT_DELETED="${git_cb} %{$fg[yellow]%}✖"
ZSH_THEME_GIT_PROMPT_RENAMED="${git_cb} %{$fg[yellow]%}➜"
ZSH_THEME_GIT_PROMPT_UNMERGED="${git_cb} %{$fg[yellow]%}═"
ZSH_THEME_GIT_PROMPT_UNTRACKED="${git_cb} %{$fg[yellow]%}✭"

# virtualenv settings
ZSH_THEME_VIRTUALENV_PREFIX="${ob}$BG[014]"
ZSH_THEME_VIRTUALENV_SUFFIX="${cb}─"
