extends Button

@onready var defaultContainer = $"../.."
var beingDragged = false
var containerArea

func _ready() -> void:
	$"..".text += " "
	text = $"..".text

func _process(delta: float) -> void:
	if beingDragged:
		global_position = get_global_mouse_position() - size/2
	elif containerArea:
		$"..".reparent(containerArea.get_parent())
		position = Vector2.ZERO
	else:
		position = Vector2.ZERO


func _on_button_down() -> void:
	beingDragged = true


func _on_button_up() -> void:
	beingDragged = false


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("StripContainer"): containerArea = area


func _on_area_2d_area_exited(area: Area2D) -> void:
	if area.is_in_group("StripContainer"): containerArea = null
