extends Area2D

signal dead

func _ready() -> void:
	position = Vector2(0, 600)
	
func _on_body_entered(body: Node2D) -> void:
	dead.emit()
