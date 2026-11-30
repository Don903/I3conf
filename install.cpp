#include <iostream>
#include <string>
#include <cstdio>
#include <stdexcept>

// Функция, выполняющая команду и возвращающая её вывод в виде строки
std::string exec(const std::string& cmd) {
  FILE* pipe = popen(cmd.c_str(), "r");
  if (!pipe) {
    throw std::runtime_error("popen() failed!");
  }
  std::string result;
  char buffer[128];
  while (fgets(buffer, sizeof(buffer), pipe) != nullptr) {
    result += buffer;
  }
  // 1. Проверяем код завершения команды
  int status = pclose(pipe);
  if (status != 0) {
    throw std::runtime_error("Command failed: " + cmd);
  }
  return result;
}

int main() {

  // создание папок конфигов
  try {
    exec("mkdir -p ~/.config/alacritty/themes/themes/");
    exec("mkdir -p ~/.config/fish/");
    exec("mkdir -p ~/.config/i3/");
    exec("mkdir -p ~/.config/i3status/");
    exec("mkdir -p ~/.config/nvim/");

    exec("mkdir -p ~/I3conf/OldConf/alacritty/themes/themes/");
    exec("mkdir -p ~/I3conf/OldConf/fish/");
    exec("mkdir -p ~/I3conf/OldConf/i3/");
    exec("mkdir -p ~/I3conf/OldConf/i3status/");
    exec("mkdir -p ~/I3conf/OldConf/nvim/");
  } catch (const std::exception& e) {
    std::cerr << "Ошибка создания папок: " << e.what() << std::endl;
  }

  // копирование старых конфигов в OldConf
  try { exec("cp ~/.config/alacritty/alacritty.toml ~/I3conf/OldConf/alacritty/ 2>/dev/null"); }
  catch (const std::exception& e) { std::cerr << "Пропуск alacritty: " << e.what() << std::endl; }
  try { exec("cp ~/.config/alacritty/themes/themes/breeze.toml ~/I3conf/OldConf/alacritty/themes/themes/ 2>/dev/null"); }
  catch (const std::exception& e) { std::cerr << "Пропуск alacritty: " << e.what() << std::endl; }
  try { exec("cp ~/.config/fish/config.fish ~/I3conf/OldConf/fish/ 2>/dev/null"); }
  catch (const std::exception& e) { std::cerr << "Пропуск fish: " << e.what() << std::endl; }
  try { exec("cp ~/.config/i3/config ~/I3conf/OldConf/i3/ 2>/dev/null"); }
  catch (const std::exception& e) { std::cerr << "Пропуск i3: " << e.what() << std::endl; }
  try { exec("cp ~/.config/i3status/config ~/I3conf/OldConf/i3status/ 2>/dev/null"); }
  catch (const std::exception& e) { std::cerr << "Пропуск i3status: " << e.what() << std::endl; }
  try { exec("cp ~/.config/nvim/init.lua ~/I3conf/OldConf/nvim/ 2>/dev/null"); }
  catch (const std::exception& e) { std::cerr << "Пропуск neovim: " << e.what() << std::endl; }

  // копирование новых конфигов в .config
  try {
    exec("cp ~/I3conf/alacritty/alacritty.toml ~/.config/alacritty/ ");
    exec("cp ~/I3conf/alacritty/themes/themes/breeze.toml ~/.config/alacritty/themes/themes/ ");
    exec("cp ~/I3conf/fish/config.fish ~/.config/fish/ ");
    exec("cp ~/I3conf/i3/config ~/.config/i3/ ");
    exec("cp ~/I3conf/i3status/config ~/.config/i3status/ ");
    exec("cp ~/I3conf/nvim/init.lua ~/.config/nvim/ ");
  } catch (const std::exception& e) {
    std::cerr << "Ошибка копирования: " << e.what() << std::endl;
  }

  std::cout << "\n[ Для работы требуется:\n"
            << "  i3, i3status, dmenu, network-manager-applet,\n"
            << "  udiskie, feh, alacritty, firefox, nsxiv, oneko,\n"
            << "  nerd-fonts-ttf (с Terminess Nerd Font),\n"
            << "  pipewire, wireplumber, pipewire-pulse ]\n";

  return 0;
}
