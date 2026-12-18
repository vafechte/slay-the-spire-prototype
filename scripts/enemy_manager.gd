extends Node2D

class_name EnemyManager

enum State { NOT_PROCESSING, PROCESSING }
var timer: Timer
var state = State.NOT_PROCESSING
var turn_queue: Array[Node] = []

signal finished

func _ready() -> void:
	timer = Timer.new()
	timer.one_shot = true
	timer.wait_time = 1.5 # change later by the enemy animation
	add_child(timer)
	timer.timeout.connect(_on_timer_timeout)

func _advance() -> void:
	if turn_queue.is_empty():
		print("Enemies turns finished")
		return

	var enemy = turn_queue.pop_front() as Enemy

	enemy.perform_action()
	# timer.wait_time = enemy.current_animation_time
	timer.start()

func _on_end_button_pressed() -> void:
	turn_queue = get_tree().get_nodes_in_group("Enemy")

	_advance()

func _on_timer_timeout() -> void:
	_advance()
