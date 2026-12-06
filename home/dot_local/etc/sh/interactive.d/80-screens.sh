# shellcheck shell=sh
# X11 screen layouts (Linux only, see .chezmoiignore)

alias startx-home='startx "$XINITRC" external-only'
alias laptop-off='xrandr --output eDP-1 --off && i3-msg restart'
alias laptop-on='xrandr --output eDP-1 --mode 2560x1600 --rate 165 && i3-msg restart'
alias external-only='xrandr --output DP-1 --mode 2560x1440 --rate 60 --primary --output eDP-1 --off && i3-msg restart'
alias screens-side='xrandr --output eDP-1 --mode 2560x1600 --rate 165 --primary --pos 0x0 --output DP-1 --mode 2560x1440 --rate 60 --right-of eDP-1 && i3-msg restart'
alias screens-mirror='xrandr --output eDP-1 --mode 2560x1600 --rate 165 --primary --output DP-1 --mode 2560x1440 --rate 60 --same-as eDP-1 && i3-msg restart'
