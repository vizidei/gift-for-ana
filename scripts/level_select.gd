extends Control


func _on_moldova_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/moldova_level.tscn")


func _on_tara_romaneasca_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/tararo_level.tscn")
