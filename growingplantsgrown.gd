extends StaticBody2D

enum {
	CARROT,
	ONION

}

var plant = Global.plantselected
var plantgrowing = false
var plant_grown = false

func _physics_process(delta: float) -> void:
	if plantgrowing == false:
		plant = Global.plantselected


func _on_area_2d_area_entered(area: Area2D) -> void:
	if not plantgrowing:
		if plant == CARROT:
			plantgrowing = true
			$growcarrottime.start()
			$plantgrowng.play("carrotr")
		if plant == ONION:
			plantgrowing = true
			$growoniontime.start()
			$plantgrowng.play("onion")
	else :
		print("ЗАНЯТО НЕЛЬЗЯ")
			


func _on_growcarrottime_timeout() -> void:
	var carrot_plant = $plantgrowng
	if carrot_plant.frame == 0:
		carrot_plant.frame = 1
		$growcarrottime.start()
	elif carrot_plant.frame == 1:
		carrot_plant.frame = 2
		plant_grown = true

func _on_growoniontime_timeout() -> void:
	var onion_plant = $plantgrowng
	if onion_plant.frame == 0:
		onion_plant.frame = 1
		$growoniontime.start()
	elif onion_plant.frame == 1:
		onion_plant.frame = 2
		plant_grown = true


func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int):
	if Input.is_action_just_pressed("click"):
		if plant_grown:
			if plant == CARROT:
				Global.numofcarrot += 1
				plantgrowing = false
				plant_grown = false
				$plantgrowng.play("no")
			if plant == ONION:
				Global.numofonion += 1
				plantgrowing = false
				plant_grown = false
				$plantgrowng.play("no")
			else:
				pass
		print("Количество морковки: " + str(Global.numofcarrot))
		print("Количество лука: " + str(Global.numofonion))
