# Catppuccin Mocha
mocha = {
    'rosewater': '#f5e0dc', 'flamingo': '#f2cdcd', 'pink': '#f5c2e7', 'mauve': '#cba6f7',
    'red': '#f38ba8', 'maroon': '#eba0ac', 'peach': '#fab387', 'yellow': '#f9e2af',
    'green': '#a6e3a1', 'teal': '#94e2d5', 'sky': '#89dceb', 'sapphire': '#74c7ec',
    'blue': '#89b4fa', 'lavender': '#b4befe',
    'text': '#cdd6f4', 'subtext1': '#bac2de', 'subtext0': '#a6adc8',
    'overlay2': '#9399b2', 'overlay1': '#7f849c', 'overlay0': '#6c7086',
    'surface2': '#585b70', 'surface1': '#45475a', 'surface0': '#313244',
    'base': '#1e1e2e', 'mantle': '#181825', 'crust': '#11111b',
}
p = mocha

# Hints (f)
c.colors.hints.bg = p['yellow']
c.colors.hints.fg = p['crust']
c.colors.hints.match.fg = p['overlay0']
c.hints.border = '1px solid ' + p['crust']
c.fonts.hints = 'bold default_size default_family'

# Completion (o, :)
c.colors.completion.category.bg = p['base']
c.colors.completion.category.fg = p['mauve']
c.colors.completion.category.border.top = p['base']
c.colors.completion.category.border.bottom = p['surface0']
c.colors.completion.even.bg = p['mantle']
c.colors.completion.odd.bg = p['mantle']
c.colors.completion.fg = [p['text'], p['subtext0'], p['subtext0']]
c.colors.completion.item.selected.bg = p['surface1']
c.colors.completion.item.selected.fg = p['text']
c.colors.completion.item.selected.border.top = p['surface1']
c.colors.completion.item.selected.border.bottom = p['surface1']
c.colors.completion.item.selected.match.fg = p['peach']
c.colors.completion.match.fg = p['peach']
c.colors.completion.scrollbar.bg = p['crust']
c.colors.completion.scrollbar.fg = p['surface2']

# Context menu
c.colors.contextmenu.menu.bg = p['base']
c.colors.contextmenu.menu.fg = p['text']
c.colors.contextmenu.selected.bg = p['surface1']
c.colors.contextmenu.selected.fg = p['text']
c.colors.contextmenu.disabled.bg = p['mantle']
c.colors.contextmenu.disabled.fg = p['overlay0']

# Downloads
c.colors.downloads.bar.bg = p['base']
c.colors.downloads.start.bg = p['blue']
c.colors.downloads.start.fg = p['crust']
c.colors.downloads.stop.bg = p['green']
c.colors.downloads.stop.fg = p['crust']
c.colors.downloads.error.bg = p['red']
c.colors.downloads.error.fg = p['crust']

# Key hints
c.colors.keyhint.bg = p['mantle']
c.colors.keyhint.fg = p['text']
c.colors.keyhint.suffix.fg = p['peach']

# Messages
c.colors.messages.error.bg = p['surface0']
c.colors.messages.error.fg = p['red']
c.colors.messages.error.border = p['red']
c.colors.messages.warning.bg = p['surface0']
c.colors.messages.warning.fg = p['peach']
c.colors.messages.warning.border = p['peach']
c.colors.messages.info.bg = p['surface0']
c.colors.messages.info.fg = p['text']
c.colors.messages.info.border = p['surface1']

# Prompts
c.colors.prompts.bg = p['mantle']
c.colors.prompts.fg = p['text']
c.colors.prompts.border = '1px solid ' + p['surface2']
c.colors.prompts.selected.bg = p['surface1']
c.colors.prompts.selected.fg = p['text']

# Status bar
c.colors.statusbar.normal.bg = p['base']
c.colors.statusbar.normal.fg = p['text']
c.colors.statusbar.insert.bg = p['green']
c.colors.statusbar.insert.fg = p['crust']
c.colors.statusbar.passthrough.bg = p['mauve']
c.colors.statusbar.passthrough.fg = p['crust']
c.colors.statusbar.caret.bg = p['peach']
c.colors.statusbar.caret.fg = p['crust']
c.colors.statusbar.caret.selection.bg = p['flamingo']
c.colors.statusbar.caret.selection.fg = p['crust']
c.colors.statusbar.command.bg = p['base']
c.colors.statusbar.command.fg = p['text']
c.colors.statusbar.private.bg = p['surface0']
c.colors.statusbar.private.fg = p['subtext1']
c.colors.statusbar.command.private.bg = p['surface0']
c.colors.statusbar.command.private.fg = p['subtext1']
c.colors.statusbar.progress.bg = p['mauve']
c.colors.statusbar.url.fg = p['text']
c.colors.statusbar.url.hover.fg = p['sky']
c.colors.statusbar.url.success.http.fg = p['teal']
c.colors.statusbar.url.success.https.fg = p['green']
c.colors.statusbar.url.warn.fg = p['yellow']
c.colors.statusbar.url.error.fg = p['red']

# Tabs
c.colors.tabs.bar.bg = p['crust']
c.colors.tabs.even.bg = p['mantle']
c.colors.tabs.odd.bg = p['mantle']
c.colors.tabs.even.fg = p['overlay2']
c.colors.tabs.odd.fg = p['overlay2']
c.colors.tabs.selected.even.bg = p['surface0']
c.colors.tabs.selected.odd.bg = p['surface0']
c.colors.tabs.selected.even.fg = p['text']
c.colors.tabs.selected.odd.fg = p['text']
c.colors.tabs.pinned.even.bg = p['mantle']
c.colors.tabs.pinned.odd.bg = p['mantle']
c.colors.tabs.pinned.even.fg = p['lavender']
c.colors.tabs.pinned.odd.fg = p['lavender']
c.colors.tabs.pinned.selected.even.bg = p['surface0']
c.colors.tabs.pinned.selected.odd.bg = p['surface0']
c.colors.tabs.pinned.selected.even.fg = p['lavender']
c.colors.tabs.pinned.selected.odd.fg = p['lavender']
c.colors.tabs.indicator.start = p['blue']
c.colors.tabs.indicator.stop = p['green']
c.colors.tabs.indicator.error = p['red']
c.colors.tabs.indicator.system = 'none'

# Page background
c.colors.webpage.bg = p['base']
