#! bash oh-my-bash.module

# ==============================================================================
# THIM INSPIRED THEME
# Clean, modern, left-aligned with user@path format
# ==============================================================================

# Git status symbols
SCM_THEME_PROMPT_DIRTY=" ${_omb_prompt_red}✗"
SCM_THEME_PROMPT_CLEAN=" ${_omb_prompt_green}✓"
SCM_THEME_PROMPT_PREFIX=" ${_omb_prompt_teal}"
SCM_THEME_PROMPT_SUFFIX="${_omb_prompt_reset_color}"

GIT_THEME_PROMPT_DIRTY="${SCM_THEME_PROMPT_DIRTY}"
GIT_THEME_PROMPT_CLEAN="${SCM_THEME_PROMPT_CLEAN}"
GIT_THEME_PROMPT_PREFIX="${SCM_THEME_PROMPT_PREFIX}"
GIT_THEME_PROMPT_SUFFIX="${SCM_THEME_PROMPT_SUFFIX}"

# ==============================================================================
# STYLE 1: PURE THIM STYLE (Recommended)
# Format: user@path git-branch ✓/✗
#         ❯
# ==============================================================================

function _omb_theme_thim_PROMPT_COMMAND {
  local user_path="$_omb_prompt_bold_teal\u$_omb_prompt_reset_color@$_omb_prompt_green\w$_omb_prompt_reset_color"
  local git_info="$(scm_prompt_info)"
  local prompt_char="$_omb_prompt_purple❯$_omb_prompt_reset_color"
  
  PS1="\n$user_path$git_info\n$prompt_char "
}

# ==============================================================================
# STYLE 2: INLINE COMPACT
# Format: user@path git-branch ✓/✗ ❯
# ==============================================================================

function _omb_theme_thim_inline_PROMPT_COMMAND {
  # Get short path: shows only parent/../current instead of full path
  local short_path=$(pwd | awk -F/ '{if (NF>2) print "../"$(NF-1)"/"$NF; else print $0}')
  
  local user_path="$_omb_prompt_bold_teal\u$_omb_prompt_reset_color@$_omb_prompt_green$short_path$_omb_prompt_reset_color"
  local git_info="$(scm_prompt_info)"
  local prompt_char="$_omb_prompt_purple❯$_omb_prompt_reset_color"
  
  PS1="\n$user_path$git_info $prompt_char "
}

# ==============================================================================
# STYLE 3: WITH TIME (like your example)
# Format: user@path git-branch ✓/✗ ······ user@host HH:MM:SS❯
# ==============================================================================

function _omb_theme_thim_time_PROMPT_COMMAND {
  local user_path="$_omb_prompt_bold_teal\u$_omb_prompt_reset_color@$_omb_prompt_green\w$_omb_prompt_reset_color"
  local git_info="$(scm_prompt_info)"
  
  # Right side: username@hostname and time
  local current_time=$(date +"%H:%M:%S")
  local right_side="$_omb_prompt_brown\u@\h$_omb_prompt_reset_color  $current_time"
  
  # Calculate padding dots
  local left_text="\u@\w$(scm_char)"
  local left_length=${#left_text}
  local right_length=$((${#USER} + ${#HOSTNAME} + 11)) # user@host + time
  local term_width=$(tput cols)
  local dots_count=$((term_width - left_length - right_length - 5))
  
  local dots=""
  if ((dots_count > 0)); then
    dots=$(printf '%*s' "$dots_count" | tr ' ' '·')
  fi
  
  local prompt_char="$_omb_prompt_purple❯$_omb_prompt_reset_color"
  
  PS1="\n$user_path$git_info $_omb_prompt_brown$dots$_omb_prompt_reset_color $right_side$prompt_char\n$_omb_prompt_purple❯$_omb_prompt_reset_color "
}

# ==============================================================================
# STYLE 4: WITH TECH VERSIONS
# Format: node v20.0.0 | python 3.11
#         user@path git-branch ✓/✗
#         ❯
# ==============================================================================

## Helper functions for version detection
function _omb_theme_thim__readNodeVersion {
  local val_node=$(node --version 2>/dev/null)
  if [[ $val_node ]]; then
    REPLY="node $val_node"
  else
    REPLY=""
  fi
}

function _omb_theme_thim__readPyVersion {
  local val_py=$(python --version 2>/dev/null | cut -d ' ' -f 2)
  if [[ $val_py ]]; then
    REPLY="py $val_py"
  else
    REPLY=""
  fi
}

function _omb_theme_thim__readGoVersion {
  local val_go=$(go version 2>/dev/null | cut -d ' ' -f 3)
  if [[ $val_go ]]; then
    REPLY="$val_go"
  else
    REPLY=""
  fi
}

function _omb_theme_thim_tech_PROMPT_COMMAND {
  local REPLY
  
  # Get tech versions
  _omb_theme_p10k__readNodeVersion
  local nodeversion=$REPLY
  _omb_theme_p10k__readPyVersion
  local pyversion=$REPLY
  _omb_theme_p10k__readGoVersion
  local goversion=$REPLY
  
  # Build tech info line
  local tech_line=""
  [[ $nodeversion ]] && tech_line="$_omb_prompt_brown$nodeversion$_omb_prompt_reset_color"
  [[ $pyversion ]] && tech_line+="${tech_line:+ | }$_omb_prompt_brown$pyversion$_omb_prompt_reset_color"
  [[ $goversion ]] && tech_line+="${tech_line:+ | }$_omb_prompt_brown$goversion$_omb_prompt_reset_color"
  
  # Main prompt line
  local user_path="$_omb_prompt_bold_teal\u$_omb_prompt_reset_color@$_omb_prompt_green\w$_omb_prompt_reset_color"
  local git_info="$(scm_prompt_info)"
  local prompt_char="$_omb_prompt_purple❯$_omb_prompt_reset_color"
  
  # Combine lines
  if [[ $tech_line ]]; then
    PS1="\n$tech_line\n$user_path$git_info\n$prompt_char "
  else
    PS1="\n$user_path$git_info\n$prompt_char "
  fi
}

# ==============================================================================
# STYLE 5: MINIMAL SINGLE LINE
# Format: user@path git ❯
# ==============================================================================

function _omb_theme_thim_minimal_PROMPT_COMMAND {
  PS1="\n$_omb_prompt_bold_teal\u$_omb_prompt_reset_color@$_omb_prompt_green\w$_omb_prompt_reset_color$(scm_prompt_info) $_omb_prompt_purple❯$_omb_prompt_reset_color "
}

# ==============================================================================
# STYLE 6: WITH ICONS (Unicode symbols)
# Format:  user  path  git-branch ✓/✗
#         ❯
# ==============================================================================

function _omb_theme_thim_icons_PROMPT_COMMAND {
  local user_icon=""
  local folder_icon="📁"
  local git_icon=""
  
  local user_path="$user_icon $_omb_prompt_bold_teal\u$_omb_prompt_reset_color  $folder_icon $_omb_prompt_green\w$_omb_prompt_reset_color"
  local git_info="$(scm_prompt_info)"
  [[ $git_info ]] && git_info=" $git_icon$git_info"
  
  local prompt_char="$_omb_prompt_purple❯$_omb_prompt_reset_color"
  
  PS1="\n$user_path$git_info\n$prompt_char "
}

# ==============================================================================
# STYLE 7: ARROW SEGMENTS (Powerline-style)
# Format: ▶ user ▶ path ▶ git-branch ✓/✗
#         ❯
# ==============================================================================

function _omb_theme_thim_arrows_PROMPT_COMMAND {
  local user_seg="$_omb_prompt_bold_teal▶ \u$_omb_prompt_reset_color"
  local path_seg=" $_omb_prompt_green▶ \w$_omb_prompt_reset_color"
  local git_info="$(scm_prompt_info)"
  [[ $git_info ]] && git_info=" $_omb_prompt_teal▶$_omb_prompt_reset_color$git_info"
  
  local prompt_char="$_omb_prompt_purple❯$_omb_prompt_reset_color"
  
  PS1="\n$user_seg$path_seg$git_info\n$prompt_char "
}

# ==============================================================================
# STYLE 8: COLORED SEGMENTS
# Format: user @ path  git-branch ✓/✗
#         ❯
# ==============================================================================

function _omb_theme_thim_colored_PROMPT_COMMAND {
  local user_path="$_omb_prompt_bold_teal\u $_omb_prompt_brown@$_omb_prompt_reset_color $_omb_prompt_green\w$_omb_prompt_reset_color"
  local git_info="$(scm_prompt_info)"
  [[ $git_info ]] && git_info=" $_omb_prompt_teal$git_info"
  
  local prompt_char="$_omb_prompt_purple❯$_omb_prompt_reset_color"
  
  PS1="\n$user_path$git_info\n$prompt_char "
}

# ==============================================================================
# ACTIVATION - Uncomment the style you want
# ==============================================================================

# _omb_util_add_prompt_command _omb_theme_thim_PROMPT_COMMAND          # Default: Clean two-line
_omb_util_add_prompt_command _omb_theme_thim_inline_PROMPT_COMMAND   # Single line
# _omb_util_add_prompt_command _omb_theme_thim_time_PROMPT_COMMAND     # With time on right
# _omb_util_add_prompt_command _omb_theme_thim_tech_PROMPT_COMMAND     # With tech versions
# _omb_util_add_prompt_command _omb_theme_thim_minimal_PROMPT_COMMAND  # Minimal single line
# _omb_util_add_prompt_command _omb_theme_thim_icons_PROMPT_COMMAND    # With Unicode icons
# _omb_util_add_prompt_command _omb_theme_thim_arrows_PROMPT_COMMAND   # Arrow segments
# _omb_util_add_prompt_command _omb_theme__colored_PROMPT_COMMAND  # Colored separators

# ==============================================================================
# CUSTOMIZATION TIPS
# ==============================================================================
# Change colors by modifying these variables:
# - $_omb_prompt_bold_teal  (username)
# - $_omb_prompt_green      (path)
# - $_omb_prompt_teal       (git branch)
# - $_omb_prompt_purple     (prompt character)
# - $_omb_prompt_red        (dirty git)
# - $_omb_prompt_green      (clean git)
#
# Change symbols:
# - Prompt char: ❯ → $ or > or ➜
# - Clean git: ✓ → ✔ or ● 
# - Dirty git: ✗ → ✘ or ✖ or ●
# ==============================================================================
