#!/bin/sh
export XMODIFIERS=@im=fcitx
if [ "$XDG_SESSION_TYPE" != wayland ]; then
  export GTK_IM_MODULE=fcitx
  export QT_IM_MODULE=fcitx
fi
