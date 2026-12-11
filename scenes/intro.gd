extends Node

func _process(_delta):
	if global.found_blackcat_item == true:
		$catsfish.visible = false
