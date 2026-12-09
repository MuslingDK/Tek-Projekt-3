extends CanvasLayer

var score = 0
var totalScore = 5
var lives = 3
var totalLives = 3
var buttons = [$TextureButton/Label,$TextureButton2/Label,$TextureButton3/Label]

func _ready():
	_update_ui()
	while score >= totalScore:
		var tal1 = randi() % 10 + 1
		var tal2 = randi() % 10 + 1
		var tegn = randi() % 2
		if tegn == 1:
			tegn = "-"
		else:
			tegn = "+"
		print(tal1 + tal2, " ", tal1 - tal2)
		if tal1 + tal2 or tal1 - tal2 <= 0:
			return
		$Mat.text = "%d %d %d" % [tal1, tegn, tal2]

func _on_wrong_cookie():
	$Mat.text = "Forkert valg!"
	lives -= 1
	await get_tree().create_timer(2).timeout
	_update_ui()

func _on_right_cookie():
	$Mat.text = "Rigtig valg!"
	score += 1
	await get_tree().create_timer(2).timeout
	_update_ui()

func _update_ui():
	$Cookies.text = "Cookies: %d /  %d" % [score, totalScore]
	$Lives.text = "Liv: %d / %d" % [lives, totalLives]




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
