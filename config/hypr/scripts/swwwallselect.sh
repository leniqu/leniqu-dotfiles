#!/bin/bash

# Папка с вашими обоями
WALL_DIR="$HOME/Pictures/Wallpapers"

# Проверяем, установлены ли rofi и awww
if ! command -v rofi &> /dev/null || ! command -v awww &> /dev/null; then
    notify-send "Ошибка" "Убедитесь, что rofi и awww установлены!"
    exit 1
fi

# Получаем список только имён файлов (без полного пути)
SELECTION=$(find "$WALL_DIR" -type f \( -name "*.jpg" -o -name "*.png" -o -name "*.jpeg" \) -exec basename {} \; | sort | rofi -dmenu -i -p "Выбор обоев:")

# Если пользователь выбрал файл, применяем его через awww
if [ -n "$SELECTION" ]; then
    FULL_PATH="$WALL_DIR/$SELECTION"
    
    # Сохраняем в историю для правого клика мыши
    touch /tmp/swww_current.txt
    current=$(cat /tmp/swww_current.txt)
    [ -n "$current" ] && echo "$current" >> /tmp/swww_history.txt
    echo "$FULL_PATH" > /tmp/swww_current.txt
    
    # Запускаем плавную смену
    awww img "$FULL_PATH" --transition-type random
fi
