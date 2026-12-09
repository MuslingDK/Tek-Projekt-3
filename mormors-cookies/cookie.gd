extends Area2D

signal collected

func _on_body_entered(body):
	print(body)
	if body is Player:
		collected.emit()
		queue_free()
	
