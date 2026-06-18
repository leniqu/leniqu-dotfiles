function fish_prompt
    # Чистая монохромная палитра (Белый + Серый)
    set -l white_color ffffff
    set -l gray_light  c4c4c4
    set -l gray_dark   5f6b7c

    # 1. Директория НАЧИНАЕТ строку (Жирный белый путь)
    set_color --bold $white_color
    echo -n (prompt_pwd)

    # 2. Статус Git (Появится темно-серым цветом, если вы в репозитории)
    if set -l git_info (fish_git_prompt)
        set_color $gray_dark
        echo -n " $git_info"
    end

    # 3. Белая стрелочка завершает промпт
    set_color $white_color
    echo -n " ❯ "

    set_color normal
end

function fish_right_prompt
    # Правое приглашение: лаконичные светло-серые часы и минуты
    set_color c4c4c4
    date "+%H:%M"
end

set fish_greeting ""

if status is-interactive

    # Универсальные пути к бинарникам через домашнюю директорию текущего юзера
    fish_add_path $HOME/.spicetify
    fish_add_path $HOME/.local/bin
    fish_add_path $HOME/bin

    # Алиасы для утилиты fetch и визуализации
    alias lv='lavat -c white' # Сделали лаву белой вместо бирюзовой
    alias ff='fastfetch'
    alias f='fastfetch'
    alias sk='~/.local/bin/suckless_fetch.bak.sh'
    alias wf='~/bin/scripts/wfetch.sh'
    alias pf='pfetch'
    alias qf='qfetch'
    alias n='neofetch'
    alias nf='neofetch'
    alias cma='cmatrix -B -C white' # Наш белый cmatrix

    # Текстовый редактор и терминальные команды (Красивый eza ls)
    alias nn='nvim .'
    alias q="printf '\033[2J\033[3J\033[1;1H'"
    alias ls='eza --icons'

    # Управление правами через doas
    alias syba='doas'
    alias fucking='doas'
    alias sudo='doas'

    # Окружение и системные утилиты
    alias tray='stalonetray --geometry 5x1+1720+0 --background "#000000" --icon-size 20'
    alias w='dbus-run-session start-hyprland'
    alias w-real='bash -c w'
    alias mangowc='dbus-run-session mango'
    alias x='startx'
    alias niri='dbus-run-session niri'
    alias niri-blur='dbus-run-session niri-blur'

    # Игры (Пути исправлены на $HOME)
    alias ns='wine "$HOME/Apps/Nine Sols/Nine Sols/NineSols.exe"'
    alias sl='gamemoderun $HOME/bin/launch-sekiro.sh'

    # Быстрый переход по папкам ваших C-проектов
    alias wm='cd ~/Docs/code/c/wms/'
    alias wwc='cd ~/Docs/code/c/wcs/'
    alias c='cd ~/Docs/code/c/'
    alias vx='cd ~/Docs/code/c/wms/vxwm/'

    # Автозапуск fastfetch при открытии терминала
    f
   
end
