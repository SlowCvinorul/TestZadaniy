extends Node2D


func _physics_process(delta: float) -> void:
	$CarrotTEXT.text = ("= " + str(Global.numofcarrot))
	$OnionTEXT.text = ("= " + str(Global.numofonion))
