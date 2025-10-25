extends Area2D
signal selectedby_mouse
var selected = false
var position_changed = false
#var speed = 5	
var selected_bodies =[]
signal trash_overlapping
signal not_in_bin
signal in_bin

func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	#var notbin = get_node("/root/Game/above_bin").get_overlapping_bodies()
	
	if event.is_action_pressed("select"):
		if position_changed==false :
			if TrashInfo.selected_bods.size()<1 :
				selected = true
				selectedby_mouse.emit()
				TrashInfo.selected_bods.append(1)
				print(TrashInfo.selected_bods)
				
				
	
			
func _input(event: InputEvent) -> void:
		if selected==true and event.is_action_pressed("change_position"):
			TrashInfo.selected_bods.pop_front()
			print(TrashInfo.selected_bods)
			position_changed=true
			selected= false	
			
func _on_area_entered(area: Area2D) -> void:
	#
	var greenbin = get_node("/root/Game/greenbin").get_overlapping_areas()
	var bluebin = get_node("/root/Game/bluebin").get_overlapping_areas()
	var graybin = get_node("/root/Game/graybin").get_overlapping_areas()
	if area not in greenbin and area not in bluebin and area not in graybin:
		if area.name == "Area2D":
			trash_overlapping.emit()
			TrashInfo.over_lapped_bodies +=0.5
	#if area in bluebin or greenbin or graybin:
		#selected = false
		#position_changed = true
		#TrashInfo.selected_bods.pop_front()
		#print(TrashInfo.selected_bods)
		
			
				

	
