extends Node

var button_status = 1 # Статус хода, 1 = X 0 = O
var game_status # Кто победитель, 1 = X 0 = O
var cache: Array[int] = [] # Массив с занятыми клетками
var step_draw = 1 # Этап ничьи, до 10

func  _process(_delta: float): # Функция FPS
	_win_game(1, 2, 3)
	_win_game(4, 5, 6)
	_win_game(7, 8, 9)
	_win_game(1, 4, 7)
	_win_game(2, 5, 8)
	_win_game(3, 6, 9)
	_win_game(1, 5, 9)
	_win_game(3, 5, 7)
	
	if button_status == 1: # Надпись ходов
		$Label.text = "Ход X"
	elif button_status == 0:
		$Label.text = "Ход O"
	
	if game_status == 1: # Надпись победы
		$Label.text = "Победа X"
		get_tree().call_group("window_game_button", "set_disabled", true)
		return
	elif game_status == 0:
		$Label.text = "Победа O"
		get_tree().call_group("window_game_button", "set_disabled", true)
		return
	
	if step_draw == 10: # Надпись ничьи
		$Label.text = "Ничья"
		get_tree().call_group("window_game_button", "set_disabled", true)
		return
	
	if not _check_draw_game(step_draw): # Проверка занятости клеток, False для ничьи
		return
	
	step_draw += 1


func _button(button_id): # Функция для сокращения написания кода
	var button = get_node("Button" + str(button_id)) as Button
	
	return button


func _win_game(pos1, pos2, pos3): # Проверка на победу: Вертикаль, Горизонталь, Диогональ
	
	if _button(pos1).get_text() == "X" and _button(pos2).get_text() == "X" and _button(pos3).get_text() == "X": 
		game_status = 1
	elif _button(pos1).get_text() == "O" and _button(pos2).get_text() == "O" and _button(pos3).get_text() == "O": 
		game_status = 0


func _check_draw_game(button_id): # Возращает занята клетка или нет 
	return _button(button_id).get_text() == "X" or _button(button_id).get_text() == "O"


func _on_button_pressed(button_id): # Сигнал нажатия по клетке
	if not cache.has(button_id) and button_status == 1:
		_button(button_id).text = "X"
		button_status = 0
		_button(button_id).disabled = true
	elif not cache.has(button_id) and button_status == 0:
		_button(button_id).text = "O"
		button_status = 1
		_button(button_id).disabled = true
	
	cache.append(button_id)
	return button_status


func _on_button_reset_pressed(): # Сигнал кнопки рестарта
	button_status = 1
	game_status = null
	cache.clear()
	step_draw = 1
	$Label.text = ""
	for button_id in range(1,10):
		_button(button_id).text = ""
	get_tree().call_group("window_game_button", "set_disabled", false)
