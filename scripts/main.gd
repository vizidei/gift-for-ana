extends Node2D


func _on_deathzone_body_entered(_body: Node2D) -> void:
	get_tree().call_deferred("reload_current_scene")
