if [ -d /etc/X11/xinit/xinitrc.d ]; then
	for f in /etc/X11/xinit/xinitrc.d/?*.sh; do
		[ -x "$f" ] && . "$f"
	done
	unset f
fi

dunst &
firefox &
alacritty -e sh -c 'tmux attach-session || exec tmux new-session' &
nvim-ui &
Telegram &
nautilus &
spotify &
# discord --start-minimized &
./.screenlayout/main.sh &
feh --no-fehbg --bg-scale Pictures/wallpaper.jpg &
picom &
# slack -u &
upwork &
exec i3
