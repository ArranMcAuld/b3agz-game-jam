extends Node3D

@export var cloud_mesh: Mesh
@export var cloud_material: Material
@export var outline_material: Material


@export var mesh_position_offset: Vector3 = Vector3.ZERO
@export var mesh_rotation_degrees: Vector3 = Vector3(0.0, -82.5, 0.0)
@export var mesh_scale: Vector3 = Vector3(0.4, 0.4, 0.4)

func _ready() -> void:
	if not cloud_mesh:
		push_warning("No cloud_mesh assigned to ", name)
		return

	
	var inner_basis := Basis.from_euler(Vector3(
		deg_to_rad(mesh_rotation_degrees.x),
		deg_to_rad(mesh_rotation_degrees.y),
		deg_to_rad(mesh_rotation_degrees.z)
	)).scaled(mesh_scale)
	var inner_transform := Transform3D(inner_basis, mesh_position_offset)

	
	var transforms: Array[Transform3D] = []
	for child in get_children():
		if child is Node3D:
			var final_transform = child.transform * inner_transform
			transforms.append(final_transform)

	
	var mm := MultiMesh.new()
	mm.transform_format = MultiMesh.TRANSFORM_3D
	mm.mesh = cloud_mesh
	mm.instance_count = transforms.size()

	for i in range(transforms.size()):
		mm.set_instance_transform(i, transforms[i])

	
	var mmi := MultiMeshInstance3D.new()
	mmi.multimesh = mm
	mmi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	
	if cloud_material:
		mmi.material_override = cloud_material
	
	if outline_material:
		mmi.material_overlay = outline_material

	add_child(mmi)
