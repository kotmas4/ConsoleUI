local task = require("@lune/task")
local stdio = require("@lune/stdio")

local function showMenu()
	print("       ConsoleUI         ")
	print("|-----------------------|")
	print("|   Made by Loliklol    |")
	print("|-----------------------|")
	print(" ")
	print("Press Ctrl + C to Exit")
	print("Press 1 to Data")
	print("Press 2 to English Alphabet")
	print("Press 3 to Russian Alphabet")
	print("Press 4 to Symbols")
	print("Press B + Enter to Back")
end

-- Таблица с данными для пунктов 2, 3 и 4
local content = {
	["2"] = "Aa Bb Cc Dd Ee Ff Gg Hh Ii Jj Kk Ll Mm Nn Oo Pp Qq Rr Ss Tt Uu Vv Ww Xx Yy Zz",
	["3"] = "Аа Бб Вв Гг Дд Ее Ёё Жж Зз Ии Йй Кк Лл Мм Нн Оо Пп Рр Сс Тт Уу Фф Хх Цц Чч Шш Щщ Ъъ Ыы Ьь Ээ Юю Яя",
	["4"] = "! @ # $ % ^ & * ( ) - _ = + [ ] { } ; : ' \" , . < > / ? \\ | ~ `"
}

-- Функция ожидания возврата в меню по нажатию 'b'
local function waitForBack()
	while true do
		local input = stdio.prompt("text", "\n(Type 'b' + Enter to return): ")
		if input and input:lower() == "b" then
			print("\nReturning to menu...\n")
			break
		end
	end
end

local function data()
	local running = true

	-- Запускаем счетчик времени в фоновом потоке
	local timerThread = task.spawn(function()
		local second = 1
		while running do
			local now = os.date()
			print(now, "/", second, "seconds (Type 'b' + Enter to return)")
			second += 1
			task.wait(1)
		end
	end)

	-- Ждем нажатия 'b' и Enter
	while running do
		local input = stdio.prompt("text", "")
		if input and input:lower() == "b" then
			running = false
			task.cancel(timerThread)
			print("\nReturning to menu...\n")
		end
	end
end

-- Основной цикл программы
while true do
	showMenu()
	local choice = stdio.prompt("text", "> ")

	if choice == "1" then
		data()
	elseif content[choice] then
		print("\n" .. content[choice])
		waitForBack()
	else
		print("Unknown command. Try again.\n")
	end
end
