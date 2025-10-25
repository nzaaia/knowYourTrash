#extends Node2D
#
#
## Called when the node enters the scene tree for the first time.
#func _ready() -> void:
	#pass # Replace with function body.
	#
#var direction = Vector2.DOWN
#var velocity = direction/9.8
#func _process(delta: float) -> void:
	#position += velocity
#var selected = false
#var position_changed=false
#
#func _input(event: InputEvent) -> void:
	#if event.is_action_pressed("mouse clicked"):
		#print('mouse clicked')
		#selected = true
		#position += get_local_mouse_position()
		#position_changed = true
##func change_position():
	##if selected == true:
##
	##else  :
		##position_changed = false
		##remove_response()		
		#
#func remove_response():
	#if selected:
		#if position_changed == true:
			#selected = false
			#print('byeee')
			##RigidBody2D
			#
#
		#
				#
			#
	#
#
	#
#
#
#func _on_clickselected() -> void:
	#pass # Replace with function body.
