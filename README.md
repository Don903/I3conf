# Minimalist i3wm Dotfiles (Void Linux / musl)

Минималистичная чёрно-белая конфигурация **i3wm** для Void Linux (musl) с автоматическим установщиком и резервным копированием старых настроек.

---

## Состав сборки

* **Оконный менеджер:** `i3` + `i3status` + `i3lock`
* **Лаунчер:** `dmenu`
* **Терминал:** `alacritty` (тема *Breeze*)
* **Оболочка:** `fish`
* **Редактор:** `neovim` (`init.lua`)
* **Звук:** `pipewire` + `wireplumber` + `pipewire-pulse`
* **Утилиты:** `feh` (обои), `nsxiv` (просмотр фото), `udiskie` (автомонтирование), `nm-applet` (сеть), `oneko`
* **Шрифт:** `Terminess Nerd Font` (`nerd-fonts-ttf`)

---

## Установка пакетов (Void Linux)

Перед применением конфигов установите необходимые зависимости:

```bash
sudo xbps-install -S \
  xorg-minimal xinit setxkbmap \
  i3 i3status i3lock dmenu \
  dex xss-lock network-manager-applet udiskie \
  feh alacritty firefox nsxiv oneko \
  pipewire wireplumber pipewire-pulse \
  nerd-fonts-ttf
```

---

## Быстрая установка конфигов

Клонируйте репозиторий строго в домашнюю директорию (`~/I3conf`), скомпилируйте установщик и запустите его:

```bash
git clone https://github.com/Don903/I3conf.git ~/I3conf
cd ~/I3conf
g++ main.cpp -o install_conf
./install_conf
```

> **Примечание:** Установщик автоматически сохранит ваши текущие конфигурации в папку `~/I3conf/OldConf/` перед заменой. Не запускайте `./install_conf` через `sudo`.

---

## Основные горячие клавиши (`$mod` = `Win` / `Super`)

| Комбинация | Действие |
| :--- | :--- |
| `$mod + t` | Открыть терминал (`alacritty`) |
| `$mod + f` | Открыть браузер (`firefox`) |
| `$mod + Enter` | Запустить меню программ (`dmenu`) |
| `$mod + q` | Закрыть активное окно |
| `$mod + Space` | Переключить раскладку клавиатуры (`us` / `ru`) |
| `$mod + j / k / l / ;` | Перемещение фокуса между окнами |
| `$mod + Shift + Space` | Переключить плавающий режим окна |
| `$mod + r` | Режим изменения размера окна |
| `$mod + Shift + c` | Перезагрузить конфиг i3 |
| `$mod + Shift + r` | Перезапустить i3 на месте |
| `$mod + Shift + e` | Выйти из X-сессии |

---

## Полезные мелочи

* **Обои:** По умолчанию конфиг ищет файл `~/img/wallpaper.png`. Поместите туда своё изображение или измените путь в `~/.config/i3/config`.
* **Системные службы (runit):** Для работы сети, флешек и блокировки экрана убедитесь, что активированы службы `dbus`, `elogind` и `NetworkManager`.
