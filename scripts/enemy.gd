extends Node2D

class_name Enemy

signal selected(enemy: Enemy)

var hp: int = 100

func _ready() -> void:
	BattleManager.register_enemy(self)
	selected.connect(BattleManager.enemy_selected)

func update() -> int:
	print("Enemy is processing")

	await get_tree().create_timer(1.5).timeout

	return 5


func take_damage(damage: int):
	var new_hp = hp - damage
	
	if new_hp <= 0:
		hp = 0
		print(name, " life point: ", hp)
		# update the visual
		print("Enemy has been slained")
		return
	
	hp = new_hp
	print(name, " life point: ", hp)


func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			print("Enemy was clicked")
			selected.emit(self)
