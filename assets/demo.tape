Output assets/demo.gif
Set Shell "zsh"
Set FontFamily "MesloLGS NF"
Set FontSize 15
Set Width 1440
Set Height 860
Set Padding 18
Set Framerate 24
Set TypingSpeed 70ms
Set Theme { "name": "oxo", "background": "#161616", "foreground": "#f2f4f8", "cursor": "#ff7eb6", "selection": "#393939", "black": "#262626", "red": "#ee5396", "green": "#42be65", "yellow": "#ffe97b", "blue": "#33b1ff", "magenta": "#ff7eb6", "cyan": "#3ddbd9", "white": "#dde1e6", "brightBlack": "#525252", "brightRed": "#ee5396", "brightGreen": "#42be65", "brightYellow": "#ffe97b", "brightBlue": "#82cfff", "brightMagenta": "#be95ff", "brightCyan": "#08bdba", "brightWhite": "#ffffff" }

Hide
Type "cd ~/.config/nvim && clear" Enter
Show
Type "nvim" Sleep 300ms Enter
Sleep 4s
Screenshot assets/raw/dashboard.png
Sleep 1s

# Telescope: find a file
Type "f"
Sleep 1.5s
Type "lsp"
Sleep 1.5s
Screenshot assets/raw/telescope.png
Sleep 800ms
Enter
Sleep 2.5s

# nvim-tree + LSP (cursor glide is visible on every jump)
Type " pv"
Sleep 2s
Type@180ms "jjjj"
Sleep 1s
Ctrl+W
Type "l"
Sleep 600ms
Type "20j"
Sleep 1.5s
Screenshot assets/raw/editor.png
Sleep 500ms

# blink.cmp: highlighted signatures, docs panel, ghost text
Type "G"
Sleep 1.2s
Type "o"
Sleep 300ms
Type@110ms "vim.api.nvim_buf_"
Sleep 3s
Screenshot assets/raw/completion.png
Tab
Sleep 1.2s
Tab
Sleep 1.5s
Escape
Sleep 400ms
Type "u"
Sleep 1.2s

# which-key leader menu
Type " "
Sleep 1.8s
Screenshot assets/raw/whichkey.png
Sleep 1s
Escape
Sleep 500ms
Type " pv"
Sleep 800ms

# Neogit: branch graph across all branches
Type " gl"
Sleep 3.5s
Screenshot assets/raw/graph.png
Type@250ms "jjj"
Sleep 1s
Type "q"
Sleep 1.2s

# Diffview: repo history with side-by-side diffs
Type " gH"
Sleep 4s
Screenshot assets/raw/history.png
Type@400ms "jj"
Sleep 2.5s
Type " gq"
Sleep 1.2s

# Live grep across the project
Type " ps"
Sleep 1.2s
Type "mason"
Sleep 1s
Enter
Sleep 2s
Down
Sleep 400ms
Down
Sleep 400ms
Down
Sleep 1.2s
Screenshot assets/raw/grep.png
Sleep 500ms
Enter
Sleep 1.5s

# toggleterm
Type " t1"
Sleep 1.5s
Type "git --no-pager log --oneline --graph -8" Enter
Sleep 2.5s
Screenshot assets/raw/terminal.png
Sleep 500ms
Hide
Ctrl+\
Ctrl+N
Type ":qa!" Enter
