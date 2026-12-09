extends CanvasLayer

signal pressed

var score = 0
var totalScore = 5
var lives = 3
var totalLives = 3


@onready var buttons = [$TextureButton/Label,$TextureButton2/Label,$TextureButton3/Label]

func _ready():
	_update_ui()

func _on_wrong_cookie():
	$Mat.text = "Forkert valg!"
	lives -= 1
	await get_tree().create_timer(2).timeout

func _on_right_cookie():
	$Mat.text = "Rigtig valg!"
	score += 1
	await get_tree().create_timer(2).timeout

func _update_ui():
	$Cookies.text = "Cookies: %d /  %d" % [score, totalScore]
	$Lives.text = "Liv: %d / %d" % [lives, totalLives]


var hasExecuted = false
var rightButton = 0
func _process(delta: float) -> void:
	if hasExecuted: return
	
	_update_ui()
	
	if score == totalScore:
		$Mat.text = "Du vandt!!"
		await get_tree().create_timer(5).timeout
		get_tree().reload_current_scene()
	
	if lives <= 0:
		$Mat.text = "Du tabte!"
		await get_tree().create_timer(5).timeout
		get_tree().reload_current_scene()
	
	var tal1 = randi() % 10 + 1
	var tal2 = randi() % 10 + 1
	var tegn = randi() % 2
	var resultat = 0
	rightButton = randi() % 3
	
	
	if tegn == 1:
		tegn = "-"
		resultat = tal1 - tal2
	else:
		tegn = "+"
		resultat = tal1 + tal2
	#print(tal1 + tal2, " ", tal1 - tal2)
	if tal1 + tal2 <= 0 or tal1 - tal2 <= 0:
		return
	
	var regnestykke = str(tal1) + " " + tegn + " " + str(tal2)

	$Mat.text = regnestykke
	
	for c in buttons.size():
		buttons[c].text = str(randi() % 20 + 1)
		
	buttons[rightButton].text = str(resultat)
	
	
	print(regnestykke)
	print(resultat)
	hasExecuted = true


func _on_texture_button_pressed() -> void:
	_pressed(0)


func _on_texture_button_2_pressed() -> void:
	_pressed(1)


func _on_texture_button_3_pressed() -> void:
	_pressed(2)

func _pressed(option : int):
	hasExecuted = false
	if option == rightButton:
		_on_right_cookie()
	else:
		_on_wrong_cookie()
	await get_tree().create_timer(2).timeout
