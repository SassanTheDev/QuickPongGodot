extends Node
var scene_manager
func _ready():
	scene_manager = get_node("SceneManager")
	scene_manager.scene_loader.loadScene("../../Scenes", "court", "res://Source/Environment/Scenes/Court/Court.tscn")
