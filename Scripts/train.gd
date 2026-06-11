# Train.gd
extends CharacterBody2D

var is_moving: bool = false

@export var wagons: Array[Wagon] = []  # ganti Node2D jadi Wagon
@export var speed: float = 300

	
func _physics_process(delta):
	if !is_multiplayer_authority(): return
	if is_moving:
		velocity.x = speed
		move_and_slide()

			
func _input(event):
	#if event.is_action_pressed("ui_accept"):  # E atau Space
		#is_moving = !is_moving  # toggle jalan/berhenti
		#print("kereta: ", "jalan" if is_moving else "berhenti")
		
	if event.is_action_pressed("ui_accept"): 
		for wagon in wagons:
			wagon.open_door()
