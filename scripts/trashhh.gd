extends CharacterBody2D
var selected = false
var position_changed = false
var speed = 1000	
var type =''

func _process(delta: float) -> void:
	var direction = Vector2.DOWN
	velocity= delta*direction*speed
	move_and_slide()

	
func _on_area_2d_selectedby_mouse() -> void:

		selected = true
		apply_scale(Vector2(1.2,1.2))

	
	
func _input(event: InputEvent) -> void:
	if selected==true and event.is_action_pressed("change_position"):

		position.x += get_local_mouse_position().x	
		speed = 4000
		position_changed=true
		TrashInfo.body_selected = false
		selected= false	
		apply_scale(Vector2(0.9,0.9))
		await get_tree().create_timer(0.005).timeout
		#TrashInfo.selected_bods.pop_front()
		
