extends Node2D

signal dead
signal gift_col

func _on_upper_pipe_body_entered(_body: Node2D) -> void:
	dead.emit()

func _on_lower_pipe_body_entered(_body: Node2D) -> void:
	dead.emit()

func _on_gift_body_entered(_body: Node2D) -> void:
	gift_col.emit()
	$gift.queue_free() 
