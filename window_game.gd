extends Node

var win # Чья победа
var bot_status # За кого играет Бот
var game_status # Кто победитель, 1 = Игрок 0 = Бот
var player_status # За кого играет Игрок
var step_draw = 1 # Этап ничьи, до 10
var move_status = 1 # Статус хода, 1 = ход Игрока 0 = ход Бота
var cache: Array[int] = [1, 2, 3, 4, 5, 6, 7, 8, 9] # Массив с занятыми клетками

func  _process(_delta: float): # Функция FPS
	if _win_game_check(1, 2, 3) or _win_game_check(4, 5, 6) or _win_game_check(7, 8, 9) or _win_game_check(1, 4, 7) or _win_game_check(2, 5, 8) or _win_game_check(3, 6, 9) or _win_game_check(1, 5, 9) or _win_game_check(3, 5, 7):
		game_status = 1 if player_status == win else 0
	
	if game_status == 1: # Победил Игрок
		$Label.text = "Победа"
		get_tree().call_group("window_game_button", "set_disabled", true)
		return
	elif game_status == 0: # Победил Бот
		$Label.text = "Поражение"
		get_tree().call_group("window_game_button", "set_disabled", true)
		return
	
	if move_status == 0: # Ход Бота
		var button_id = cache.pick_random()
		move_status = 1
		
		cache.erase(button_id)
		_button(button_id).disabled = true
		_button(button_id).text = bot_status
	
	if not cache:
		$Label.text = "Ничья"
		get_tree().call_group("window_game_button", "set_disabled", true)


func _button(button_id): # Возращает имя узла
	var button = get_node("Button" + str(button_id)) as Button
	
	return button


func _win_game_check(pos1, pos2, pos3): # Проверка на победу: Вертикаль, Горизонталь, Диогональ
	if _button(pos1).get_text() == "X" and _button(pos2).get_text() == "X" and _button(pos3).get_text() == "X": 
		win = "X"
		return true 
	elif _button(pos1).get_text() == "O" and _button(pos2).get_text() == "O" and _button(pos3).get_text() == "O": 
		win = "O"
		return true


func _on_button_pressed(button_id): # Сигнал нажатия по клетке
	if move_status == 1:
		move_status = 0
		
		_button(button_id).text = player_status
		_button(button_id).disabled = true
		cache.erase(button_id)


func _on_button_reset_pressed(): # Сигнал кнопки рестарта
	move_status = 1
	bot_status = null
	game_status = null
	player_status = null
	cache = [1, 2, 3, 4, 5, 6, 7, 8, 9]
	$Label.text = "Выберите Игрока ->"
	for button_id in range(1,10):
		_button(button_id).text = ""
	get_tree().call_group("button_x_or_o", "set_disabled", false)
	get_tree().call_group("window_game_button", "set_disabled", true)


func _on_player_pressed(player): # Выбор игрока X
	if player == "X":
		bot_status = "O"
		player_status = "X"
	elif player == "O":
		move_status = 0
		bot_status = "X"
		player_status = "O"
	
	$Label.text = ""
	get_tree().call_group("button_x_or_o", "set_disabled", true)
	get_tree().call_group("window_game_button", "set_disabled", false)
