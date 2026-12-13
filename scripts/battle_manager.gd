extends Node

# battle manager is an autoload

var current_target: Enemy = null
var player: Player = null

var enemies: Array[Enemy] = []

func _ready() -> void:
	player = get_tree().get_first_node_in_group("Player")

	if not player:
		printerr("Could not found the Player Path")
		return
	
	print(player.name)

func register_enemy(enemy: Enemy):
	enemies.append(enemy)

func enemy_selected(enemy: Enemy) -> void:
	current_target = enemy
	print(enemy.name)

func apply_card_effect_to_enemies(card: Card) -> void:
	match card.data.target_type:
		CardData.TargetType.PLAYER:
			pass
		CardData.TargetType.SINGLE_ENEMY:
			if current_target:
				current_target.take_damage(card.data.damage)
		CardData.TargetType.ALL_ENEMIES:
			for enemy in get_tree().get_nodes_in_group("Enemy"):
				(enemy as Enemy).take_damage(card.data.damage)
		CardData.TargetType.RANDOM_ENEMIES:
			pass
