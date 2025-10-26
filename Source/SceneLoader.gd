extends Node
func isTargetSceneValid(target_scene):
	if has_node(target_scene):
		return true
	else:
		push_error("Invalid target scene: " + target_scene)
		return false
func isSceneAddressValid(scene_address):
	if ResourceLoader.exists(scene_address):
		return true
	else:
		push_error("Invalid path: " +   scene_address)
		return false

func loadScene(target_scene, scene_name, scene_address):
	if(!isSceneAddressValid(scene_address)):
		return
	if(!isTargetSceneValid(target_scene)):
		return
	var scene_packed = load(scene_address)
	var scene = scene_packed.instantiate()
	scene.name = scene_name
	get_node(target_scene).add_child(scene)
