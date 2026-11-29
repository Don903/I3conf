
if status is-login
    if test -z "$DISPLAY"; and test (tty) = "/dev/tty1"
        exec startx
    end
end

if status is-interactive
	#ifastfetch  #Commands to run in interactive sessions can go here
    set -g fish_greeting "  Hi, don"

    alias ls='lsd'
    alias cat='bat'
    alias vim='nvim'
    alias nano='nvim'
    alias pwoff='poweroff'
    alias vvid='mpv --fs'
    alias vimg='nsxiv'
    alias clock='tty-clock -ScC7u'
    alias cdCA='cd ~/C++/ascii/'
    alias reboot='sudo reboot'
    alias poweroff='sudo poweroff'

    zoxide init fish | source
end
