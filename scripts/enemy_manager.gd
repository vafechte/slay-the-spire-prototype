extends Node2D

class_name EnemyManager

func _on_end_button_pressed() -> void:
	var enemies = get_tree().get_nodes_in_group("Enemy") as Array[Enemy]

	for enemy in enemies:
		var data = await enemy.update()

		print(data)
