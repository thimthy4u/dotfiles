# My Bash Dotfiles

Custom Bash configuration with a Powerlevel10k-inspired theme for Oh My Bash.

## ✨ Features

- 🎨 Clean, modern Powerlevel10k-style prompt
- 📁 Shortened path display (`../parent/current`)
- 🔀 Git branch and status indicators
- ⚡ Fast and lightweight
- 🎯 Single-line format for efficiency
- 🎨 Multiple style options included

## 📸 Preview

```bash
thim@../projects/mylearncppcode  main ✓ ❯
```

## 🚀 Quick Install

### Prerequisites

- Bash shell
- [Oh My Bash](https://github.com/ohmybash/oh-my-bash) installed
- Git

### Installation

1. **Clone this repository:**
   ```bash
   git clone https://github.com/yourusername/dotfiles.git ~/dotfiles
   cd ~/dotfiles
   ```

2. **Run the install script:**
   ```bash
   chmod +x install.sh
   ./install.sh
   ```

3. **Reload your shell:**
   ```bash
   source ~/.bashrc
   ```

## 📁 Repository Structure

```
dotfiles/
├── README.md
├── install.sh                    # Installation script
├── bashrc                        # Main bashrc configuration
└── oh-my-bash/
    └── themes/
        └── p10k-custom/
            └── p10k-custom.theme.sh
```

## 🎨 Available Styles

The theme includes 8 different prompt styles:

1. **Default (Two-line)** - Clean separation
2. **Inline** - Everything on one line *(Active)*
3. **With Time** - Shows time on the right with dots
4. **Tech Versions** - Displays Node/Python/Go versions
5. **Minimal** - Ultra-compact single line
6. **Icons** - With Unicode symbols
7. **Arrows** - Powerline-style segments
8. **Colored** - Enhanced color separators

### Switching Styles

Edit `~/.oh-my-bash/themes/p10k-custom/p10k-custom.theme.sh` and uncomment your preferred style:

```bash
# Find this section at the bottom:
_omb_util_add_prompt_command _omb_theme_p10k_inline_PROMPT_COMMAND   # Current
# _omb_util_add_prompt_command _omb_theme_p10k_PROMPT_COMMAND        # Two-line
# _omb_util_add_prompt_command _omb_theme_p10k_minimal_PROMPT_COMMAND # Minimal
```

Then reload: `source ~/.bashrc`

## 🎨 Customization

### Change Colors

Edit the theme file and modify these color variables:

```bash
$_omb_prompt_bold_teal   # Username
$_omb_prompt_green       # Path
$_omb_prompt_teal        # Git branch
$_omb_prompt_purple      # Prompt character
$_omb_prompt_red         # Dirty git status
```

### Change Symbols

```bash
# Git symbols
SCM_THEME_PROMPT_DIRTY=" ${_omb_prompt_red}✗"    # Change ✗ to ✘ or ●
SCM_THEME_PROMPT_CLEAN=" ${_omb_prompt_green}✓"  # Change ✓ to ✔ or ●

# Prompt character (in the function)
local prompt_char="$_omb_prompt_purple❯"          # Change ❯ to $ or > or ➜
```

### Path Display Options

**Current:** `../parent/current` (short path)

**Full path:** Replace in the inline function:
```bash
local user_path="$_omb_prompt_bold_teal\u$_omb_prompt_reset_color@$_omb_prompt_green\w$_omb_prompt_reset_color"
```

**Current directory only:**
```bash
local user_path="$_omb_prompt_bold_teal\u$_omb_prompt_reset_color@$_omb_prompt_green\W$_omb_prompt_reset_color"
```

## 🔧 Manual Installation

If you prefer manual setup:

1. **Copy theme:**
   ```bash
   cp -r oh-my-bash/themes/p10k-custom ~/.oh-my-bash/themes/
   ```

2. **Update .bashrc:**
   ```bash
   echo 'OSH_THEME="p10k-custom"' >> ~/.bashrc
   source ~/.bashrc
   ```

## 🆕 Installing on a New Machine

```bash
# 1. Install Oh My Bash first
bash -c "$(curl -fsSL https://raw.githubusercontent.com/ohmybash/oh-my-bash/master/tools/install.sh)"

# 2. Clone your dotfiles
git clone https://github.com/yourusername/dotfiles.git ~/dotfiles

# 3. Run install script
cd ~/dotfiles
chmod +x install.sh
./install.sh
```

## 📝 What Gets Modified

The install script will:
- ✅ Backup your existing `.bashrc` to `.bashrc.backup`
- ✅ Copy the custom theme to Oh My Bash themes directory
- ✅ Update your `.bashrc` to use the new theme
- ✅ Reload your shell configuration

## 🔄 Updating

To update your dotfiles:

```bash
cd ~/dotfiles
git pull origin main
./install.sh
```

## 🐛 Troubleshooting

### Theme not loading?

Check if Oh My Bash is properly installed:
```bash
echo $OSH
# Should output: /home/yourusername/.oh-my-bash
```

### Colors not showing?

Ensure your terminal supports 256 colors:
```bash
echo $TERM
# Should be: xterm-256color or similar
```

### Git info not showing?

Make sure you're in a git repository:
```bash
git status
```

## 📚 Resources

- [Oh My Bash Documentation](https://github.com/ohmybash/oh-my-bash)
- [Bash Prompt Customization](https://wiki.archlinux.org/title/Bash/Prompt_customization)
- [ANSI Color Codes](https://en.wikipedia.org/wiki/ANSI_escape_code#Colors)

## 🤝 Contributing

Feel free to fork this repository and customize it for your needs!

1. Fork the repo
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

MIT License - feel free to use and modify as you wish!

## 👤 Author

**Your Name**
- GitHub: [@thimthy4u](https://github.com/thimthy4u)

---

⭐ If you found this helpful, consider giving it a star!
