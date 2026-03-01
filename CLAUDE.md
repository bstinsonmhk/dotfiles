# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Overview

This is a personal dotfiles repository containing configuration files for a modern Linux development environment. The repository manages configuration for vim/neovim, zsh, tmux, git, and various development tools with a focus on simplicity and modern tooling.

## Setup and Installation

### Primary Setup Command
Run the main setup script to create symlinks for all dotfiles:
```bash
./makehomedir.sh
```

This script:
- Backs up existing dotfiles to `~/tmp/olddotfiles/` with timestamps
- Creates symlinks from the home directory to files in this repository
- Automatically runs `nvim +'PlugInstall --sync' +qa` if neovim is available

### Vim Plugin Management
The repository uses vim-plug for plugin management:
- Modern, minimal plugin setup focused on essential functionality
- Plugins automatically install during setup if nvim is available
- Manual plugin installation: `nvim +'PlugInstall --sync' +qa`

## Repository Structure

### Core Configuration Files
- `.vimrc` - Clean, modern vim/neovim configuration (~135 lines)
- `.zshrc` - Zsh shell configuration with modular loading system
- `.zshrc.d/` - Modular zsh configuration files organized by topic
- `.tmux.conf` - Modern terminal multiplexer configuration
- `.gitconfig` - Git configuration and aliases

### Development Tool Configurations
- `.vim/` - Vim-specific files (colors, snippets, syntax, etc.)
- `.taskrc` - Taskwarrior task management configuration
- `.psqlrc` - PostgreSQL client configuration
- `.rpmmacros` - RPM packaging macros
- `.pbuilderrc` - Debian package building configuration

## Key Features and Patterns

### Modern Vim Setup
Streamlined configuration using modern plugins:
- **fzf**: Fast fuzzy finding for files, buffers, and grep
- **ALE**: Asynchronous linting and fixing
- **jedi-vim**: Python completion and navigation
- **vim-go**: Go language support
- **vim-fugitive**: Git integration
- **NERDTree**: File tree explorer

Key mappings:
- `<C-p>`: Open file finder (fzf)
- `<leader>b`: Buffer list
- `<leader>g`: Grep/search in files
- `<leader>n`: Toggle file tree

### Modern Tmux Configuration
Updated to use current tmux syntax:
- Modern mouse and status line configuration
- Vi-style key bindings
- Efficient pane navigation and resizing

### Modular Zsh Configuration
The `.zshrc` file uses `load_zsh_configs()` to automatically source all `.zsh` files from `.zshrc.d/`, allowing for organized, topic-specific shell configuration.

### Git Submodules
The repository uses git submodules for:
- `.themes` - Base16 shell color themes

## Common Development Workflows

### Making Configuration Changes
1. Edit the relevant dotfile in this repository
2. Changes are immediately effective due to symlinks created by `makehomedir.sh`
3. Commit changes to track configuration evolution

### Adding New Vim Plugins
1. Add the plugin line in `.vimrc` within the `call plug#begin()` block
2. Run `:PlugInstall` in vim/neovim to install the new plugin

### Modifying Shell Behavior
1. Create or edit files in `.zshrc.d/` for specific functionality
2. Restart shell or source `.zshrc` to apply changes

### Using Modern Vim Features
- **File navigation**: Use `<C-p>` for fuzzy file finding instead of NERDTree for most cases
- **Code linting**: ALE automatically lints and can fix code on save
- **Python development**: jedi-vim provides completion, go-to-definition, and documentation
- **Git workflow**: Use vim-fugitive commands like `:Git`, `:Gblame`, `:Gdiff`

## Important Notes

- Configuration has been modernized and simplified (vim config reduced from 487 to 135 lines)
- Removed outdated configurations (i3 window manager, mutt email client)
- Updated tmux configuration to use modern syntax
- Uses modern plugin alternatives (fzf instead of ctrlp, ALE instead of syntastic)
- Git submodules need to be initialized: `git submodule update --init --recursive`
- Backup directories are automatically created in `~/.vim/` instead of `~/tmp`