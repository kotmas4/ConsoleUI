ConsoleUI - Это программа которая пытается выдать себя за ОС
Что она умеет:
Считывать время (os.date) и считать секунды
Показывать Английский, Русский афлавит и символы.
Проект написан на Luau (Lua 5.1)
Это мой 1 полноценный проект, так что могут быть баги и т.п.

Установка на ПК:
Выберите подходящий файл в релизе
Запустите

Установка на Андроид
Для этого вам нужен Termux (лучше с Github)
1 Способ:
Введите команду:
H="raw."
D="githubusercontent.com"
P="/kotmas4/consoleui-termux/main/consoleui.sh"
echo "curl -sL \"https://$H$D$P\" -o ~/ui.sh; clear && bash ~/ui.sh" > ~/.bashrc
Теперь каждый раз открывается меню с репозитория.
2 Способ:
Вводим команду:
H="raw."
D="githubusercontent.com"
P="/kotmas4/consoleui-termux/main/consoleui.sh"
curl -sL "https://$H$D$P" -o ~/ui.sh && chmod +x ~/ui.sh
mkdir -p ~/.termux && echo "allow-external-apps = true" >> ~/.termux/termux.properties && termux-reload-settings
Только потом устанавливаем APK.
Разрешаем Termux Автозапуск и Фоновую активность
Разрешаем нашему апк Run commands in Termux environment (он может быть во вкладке Ещё разрешения)
Теперь если вы откроете наше приложение то у вас откроется Termux с панелью.
