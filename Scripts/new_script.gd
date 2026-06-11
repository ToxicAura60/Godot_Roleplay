class_name Wagon
extends Node2D

signal player_entered

@export var exterior: Node2D
@export var area: Area2D
@export var doors: Array[TrainDoor]

func open_door():
	if multiplayer.is_server():
		_open_door()
	else:
		request_open_door.rpc_id(1)

func close_door():
	if multiplayer.is_server():
		_close_door()
	else:
		request_close_door.rpc_id(1)

@rpc("any_peer", "reliable")
func request_open_door():
	if !multiplayer.is_server():
		return

	_open_door()

@rpc("any_peer", "reliable")
func request_close_door():
	if !multiplayer.is_server():
		return

	_close_door()

func _open_door():
	for door in doors:
		door.open_door()

func _close_door():
	for door in doors:
		door.close_door()

func _ready():
	area.body_entered.connect(_on_area_2d_body_entered)

func _on_area_2d_body_entered(body):
	if body.is_in_group("player"):
		emit_signal("player_entered")
