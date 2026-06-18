# leniqu-dotfiles

> Мои персональные дотфайлы для Gentoo Linux (Zen 4 + RTX 4070 Super).
> Быстрый, плавный и минималистичный сетап на базе Hyprland и шелла Fish.

## 🛠 Компоненты сетапа
* **WM:** Hyprland
* **Shell:** Fish
* **Terminal:** Kitty
* **Application Launcher:** Rofi
* **Status Bar:** Waybar
* **Wallpaper Engine:** Waypaper
* **Audio Visualizer:** Cava

---

## 🚀 Как установить (How to install)

### 1. Склонируй репозиторий
```bash
git clone https://github.com/leniqu/leniqu-dotfiles.git ~/dotfiles
```

### 2. Скопируй конфигурации в систему
Перед копированием убедись, что сделал бэкап своих старых конфигов, если они есть!

```bash
# Создаем папку ~/.config, если её нет
mkdir -p ~/.config

# Копируем дотфайлы программ
cp -r ~/dotfiles/config/* ~/.config/

# (Опционально) Скопировать настройки Portage для Gentoo
doas cp -r ~/dotfiles/portage/* /etc/portage/
```

### 3. Перезапусти окружение
Перезапусти Hyprland (`Ctrl+Mod+M` или твоё сочетание клавиш), чтобы применились все новые темы, бинды и панели.
