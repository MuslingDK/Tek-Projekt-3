extends Node2D

signal caught

var looking := false

@onready var timer: Timer = $Timer
@onready var vision: Area2D = $Vision

func _ready():
	timer.timeout.connect(_on_timer_timeout)
	timer.start(randf_range(2.0, 4.0))

func _on_timer_timeout():
	looking = not looking
	$Sprite2D.modulate = Color.RED if looking else Color.WHITE
	timer.start(randf_range(1.5, 3.5))

func _physics_process(_delta):
	if not looking:
		return
	for body in vision.get_overlapping_bodies():
		if body.is_in_group("player") and body.velocity.length() > 0.0:
			caught.emit()
