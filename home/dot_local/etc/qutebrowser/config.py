import os

# Ignore autoconfig.yml
config.load_autoconfig(False)

# Storage
config.set('auto_save.session', True)
config.set('completion.web_history.max_items', 10000)
config.set('downloads.location.directory', os.environ['HOME'])

# Content
config.set('url.default_page', 'https://archlinux.org')
config.set('url.start_pages', 'https://archlinux.org')
config.set('content.default_encoding', 'utf-8')
config.set('content.tls.certificate_errors', 'ask-block-thirdparty')

# Focus
config.set('new_instance_open_target', 'tab-silent')
config.set('editor.command', ['wezterm', '-e', 'nvim', '{}'])

# Dark mode
config.set('colors.webpage.preferred_color_scheme', 'dark')

# Theme
config.source('themes/catppuccin-mocha.py')

# Private settings
if (config.configdir / 'private.py').exists():
    config.source('private.py')
