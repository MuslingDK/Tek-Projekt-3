extends CanvasLayer

var score = 0
var total_score = 5
var lives = 3
var total_lives = 3
var right_button = 0

@onready var buttons = [
	$Button,
	$Button2,
	$Button3
]


func _ready():
	update_ui()
	new_question()


func update_ui():
	$Cookies.text = "Cookies: %d / %d" % [score, total_score]
	$Lives.text = "Liv: %d / %d" % [lives, total_lives]


func new_question():
	var tal1 = randi_range(1, 10)
	var tal2 = randi_range(1, 10)
	var tegn = "+"
	var resultat = tal1 + tal2

	if randi() % 2 == 0:
		tegn = "-"
		tal1 = randi_range(2, 10)
		tal2 = randi_range(1, tal1 - 1)
		resultat = tal1 - tal2


	var wrong_answers = range(1, 21)
	wrong_answers.erase(resultat)
	wrong_answers.shuffle()

	right_button = randi() % buttons.size()
	for i in buttons.size():
		buttons[i].text = str(wrong_answers[i])
	buttons[right_button].text = str(resultat)

	$Panel/Mat.text = "%d %s %d" % [tal1, tegn, tal2]
	set_buttons_disabled(false)


func set_buttons_disabled(disabled: bool):
	for button in buttons:
		button.disabled = disabled


func pressed(option: int):
	set_buttons_disabled(true)
	
	for b in buttons:
		b.text = ""
	
	if option == right_button:
		on_right_cookie()
	else:
		on_wrong_cookie()
	
	update_ui()
	await get_tree().create_timer(2.0).timeout
	
	if score >= total_score:
		end_game("Du vandt!!")
	elif lives <= 0:
		end_game("Du tabte!")
	else:
		new_question()


func on_wrong_cookie():
	$Panel/Mat.text = "Forkert valg!"
	lives -= 1


func on_right_cookie():
	$Panel/Mat.text = "Rigtigt valg!"
	score += 1


func end_game(message: String):
	$Panel/Mat.text = message
	await get_tree().create_timer(5.0).timeout
	get_tree().reload_current_scene()


func _on_button_pressed() -> void:
	pressed(0)


func _on_button_2_pressed() -> void:
	pressed(1)


func _on_button_3_pressed() -> void:
	pressed(2)
