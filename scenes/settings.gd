extends Node2D

@onready var slider: HSlider = $HSlider

func _ready() -> void:
	var bus_idx := AudioServer.get_bus_index("Music")
	if AudioServer.is_bus_mute(bus_idx):
		slider.value = 0.0
	else:
		slider.value = db_to_linear(AudioServer.get_bus_volume_db(bus_idx))

func _on_h_slider_value_changed(value: float) -> void:
	var bus_idx := AudioServer.get_bus_index("Music")
	AudioServer.set_bus_volume_db(bus_idx, linear_to_db(value))
	AudioServer.set_bus_mute(bus_idx, value <= 0.01)

func _on_button_pressed() -> void:
	slider.value = 0.0

func _on_button_2_pressed() -> void:
	slider.value = 0.5

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/1.tscn")
