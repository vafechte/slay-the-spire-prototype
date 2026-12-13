extends Node2D

@export var h_box_container: HBoxContainer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var card_scene: PackedScene = load("res://scenes/card.tscn")

	var card: Card = card_scene.instantiate()
	var card1: Card = card_scene.instantiate()

	
	h_box_container.add_child(card)
	h_box_container.add_child(card1)

	card.init("res://resources/card/card01.tres")
	card1.init("res://resources/card/card02.tres")

	card.global_position = Vector2(200.0, 200.0)
	card1.global_position = Vector2(200.0, 400.0)
