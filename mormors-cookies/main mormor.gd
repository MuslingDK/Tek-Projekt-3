extends Node2D

var total := 0
var score := 0

func _ready():
	var cookies = get_tree().get_nodes_in_group("cookies")
	total = cookies.size()
	for c in cookies:
		c.collected.connect(_on_cookie_collected)
	$Mormor.caught.connect(_on_caught)
	_update_ui()

func _on_cookie_collected():
	score += 1
	_update_ui()
	if score >= total:
		$CanvasLayer/Label.text = "Du vandt!!"
		get_tree().paused = true

func _on_caught():
	$CanvasLayer/Label.text = "Mormor opdagede dig!!"
	await get_tree().create_timer(1.5).timeout
	get_tree().reload_current_scene()

func _update_ui():
	$UI/Label.text = "Cookies: %d /  %d" % [score, total]
