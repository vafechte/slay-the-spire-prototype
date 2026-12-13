extends Node2D

class_name Player

var hp: int = 100

func take_damage(damage: int):
	var new_hp = hp - damage
	
	if new_hp <= 0:
		hp = 0
		print(name, " life point: ", hp)
		# update the visual
		print("Player has been slained")
		return
	
	hp = new_hp
	print(name, " life point: ", hp)
