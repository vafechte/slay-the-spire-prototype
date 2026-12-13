extends Control

class_name Card

@onready var button: Button = $Button

signal attack(card: Card)

var data: CardData = null

func _ready() -> void:
	attack.connect(BattleManager.apply_card_effect_to_enemies)

func _on_button_button_up() -> void:
	print("released")
	attack.emit(self)

func _on_button_button_down() -> void:
	print("pressed")

func init(card_data_path: String):
	data = load(card_data_path)

	button.icon = load(data.sprite_path)
