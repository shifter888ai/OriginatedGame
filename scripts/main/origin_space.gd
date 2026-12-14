extends Node3D
## Sprint 1: a minimal, local-first 3D creation workspace.

const MOVE_STEP := 0.35
const ROTATE_STEP := 0.12
const SCALE_STEP := 0.1

var camera: Camera3D
var selected: StaticBody3D
var status_label: Label
var help_label: Label
var objects_root: Node3D
var mouse_look := false
var camera_yaw := 0.0
var camera_pitch := -0.25

func _ready() -> void:
    _build_world()
    _build_interface()
    _update_camera_rotation()

func _build_world() -> void:
    var environment := WorldEnvironment.new()
    var env := Environment.new()
    env.background_mode = Environment.BG_SKY
    env.sky = Sky.new()
    env.sky.sky_material = ProceduralSkyMaterial.new()
    env.ambient_light_source = Environment.AMBIENT_SOURCE_SKY
    env.ambient_light_energy = 0.65
    environment.environment = env
    add_child(environment)

    var sun := DirectionalLight3D.new()
    sun.rotation_degrees = Vector3(-55.0, -25.0, 0.0)
    sun.light_energy = 1.2
    add_child(sun)

    var floor_body := StaticBody3D.new()
    floor_body.name = "WorkspaceFloor"
    var floor_mesh := MeshInstance3D.new()
    var plane := PlaneMesh.new()
    plane.size = Vector2(80.0, 80.0)
    floor_mesh.mesh = plane
    var floor_material := StandardMaterial3D.new()
    floor_material.albedo_color = Color(0.12, 0.15, 0.19)
    floor_material.roughness = 0.95
    floor_mesh.material_override = floor_material
    floor_body.add_child(floor_mesh)
    var floor_collision := CollisionShape3D.new()
    var floor_shape := BoxShape3D.new()
    floor_shape.size = Vector3(80.0, 0.2, 80.0)
    floor_collision.shape = floor_shape
    floor_collision.position.y = -0.1
    floor_body.add_child(floor_collision)
    add_child(floor_body)

    var grid := GridMap.new()
    grid.name = "GridReference"
    # A lightweight visual grid made from thin lines.
    var grid_root := Node3D.new()
    grid_root.name = "GridLines"
    var line_material := StandardMaterial3D.new()
    line_material.albedo_color = Color(0.27, 0.32, 0.38)
    line_material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
    for i in range(-20, 21):
        _add_grid_line(grid_root, Vector3(float(i), 0.006, -20.0), Vector3(float(i), 0.006, 20.0), line_material)
        _add_grid_line(grid_root, Vector3(-20.0, 0.006, float(i)), Vector3(20.0, 0.006, float(i)), line_material)
    add_child(grid_root)

    objects_root = Node3D.new()
    objects_root.name = "Creations"
    add_child(objects_root)

    camera = Camera3D.new()
    camera.name = "OriginCamera"
    camera.position = Vector3(0.0, 5.0, 12.0)
    camera.current = true
    add_child(camera)
    camera.look_at(Vector3.ZERO, Vector3.UP)

func _add_grid_line(parent: Node3D, start: Vector3, finish: Vector3, material: Material) -> void:
    var mesh_instance := MeshInstance3D.new()
    var mesh := ImmediateMesh.new()
    mesh.surface_begin(Mesh.PRIMITIVE_LINES, material)
    mesh.surface_add_vertex(start)
    mesh.surface_add_vertex(finish)
    mesh.surface_end()
    mesh_instance.mesh = mesh
    parent.add_child(mesh_instance)

func _build_interface() -> void:
    var layer := CanvasLayer.new()
    add_child(layer)
    var panel := PanelContainer.new()
    panel.position = Vector2(18, 18)
    panel.custom_minimum_size = Vector2(390, 0)
    layer.add_child(panel)
    var column := VBoxContainer.new()
    column.add_theme_constant_override("separation", 7)
    panel.add_child(column)

    var heading := Label.new()
    heading.text = "ORIGIN SPACE"
    heading.add_theme_font_size_override("font_size", 22)
    column.add_child(heading)

    help_label = Label.new()
    help_label.text = "CREATE   1 Cube   2 Sphere   3 Cylinder\nSELECT   Left-click an object\nCAMERA   WASD move · Q/E down/up · Right-drag look · Wheel zoom\nEDIT   Arrows move · PageUp/PageDown height\n         R/F rotate · +/- scale · Delete remove"
    help_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    column.add_child(help_label)

    status_label = Label.new()
    status_label.text = "Ready — create your first object."
    status_label.add_theme_color_override("font_color", Color(0.55, 0.9, 0.72))
    column.add_child(status_label)

func _unhandled_input(event: InputEvent) -> void:
    if event is InputEventMouseButton:
        if event.button_index == MOUSE_BUTTON_RIGHT:
            mouse_look = event.pressed
            Input.mouse_mode = Input.MOUSE_MODE_CAPTURED if mouse_look else Input.MOUSE_MODE_VISIBLE
        elif event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
            _select_at(event.position)
        elif event.pressed and event.button_index == MOUSE_BUTTON_WHEEL_UP:
            camera.position += -camera.global_basis.z * 0.8
        elif event.pressed and event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
            camera.position += camera.global_basis.z * 0.8
    elif event is InputEventMouseMotion and mouse_look:
        camera_yaw -= event.relative.x * 0.004
        camera_pitch = clamp(camera_pitch - event.relative.y * 0.004, -1.35, 0.35)
        _update_camera_rotation()
    elif event is InputEventKey and event.pressed and not event.echo:
        _handle_key(event)

func _process(delta: float) -> void:
    var direction := Vector3.ZERO
    if Input.is_key_pressed(KEY_W):
        direction -= camera.global_basis.z
    if Input.is_key_pressed(KEY_S):
        direction += camera.global_basis.z
    if Input.is_key_pressed(KEY_A):
        direction -= camera.global_basis.x
    if Input.is_key_pressed(KEY_D):
        direction += camera.global_basis.x
    if Input.is_key_pressed(KEY_Q):
        direction += Vector3.DOWN
    if Input.is_key_pressed(KEY_E):
        direction += Vector3.UP
    if direction.length_squared() > 0.0:
        camera.position += direction.normalized() * 8.0 * delta

func _update_camera_rotation() -> void:
    camera.rotation = Vector3(camera_pitch, camera_yaw, 0.0)

func _handle_key(event: InputEventKey) -> void:
    match event.keycode:
        KEY_1:
            _create_object("Cube")
        KEY_2:
            _create_object("Sphere")
        KEY_3:
            _create_object("Cylinder")
        KEY_UP:
            _move_selected(Vector3(0, 0, -MOVE_STEP))
        KEY_DOWN:
            _move_selected(Vector3(0, 0, MOVE_STEP))
        KEY_LEFT:
            _move_selected(Vector3(-MOVE_STEP, 0, 0))
        KEY_RIGHT:
            _move_selected(Vector3(MOVE_STEP, 0, 0))
        KEY_PAGEUP:
            _move_selected(Vector3.UP * MOVE_STEP)
        KEY_PAGEDOWN:
            _move_selected(Vector3.DOWN * MOVE_STEP)
        KEY_R:
            if is_instance_valid(selected):
                selected.rotate_y(ROTATE_STEP)
        KEY_F:
            if is_instance_valid(selected):
                selected.rotate_y(-ROTATE_STEP)
        KEY_EQUAL, KEY_KP_ADD:
            _scale_selected(1.0 + SCALE_STEP)
        KEY_MINUS, KEY_KP_SUBTRACT:
            _scale_selected(1.0 - SCALE_STEP)
        KEY_DELETE, KEY_BACKSPACE:
            if is_instance_valid(selected):
                selected.queue_free()
                selected = null
                status_label.text = "Object removed."
        KEY_ESCAPE:
            mouse_look = false
            Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _create_object(kind: String) -> void:
    var body := StaticBody3D.new()
    body.name = "%s_%02d" % [kind, objects_root.get_child_count() + 1]
    body.position = camera.global_position - camera.global_basis.z * 6.0
    body.position.y = maxf(body.position.y, 0.8)

    var mesh_instance := MeshInstance3D.new()
    var shape: Shape3D
    match kind:
        "Cube":
            var box := BoxMesh.new()
            box.size = Vector3.ONE
            mesh_instance.mesh = box
            shape = BoxShape3D.new()
        "Sphere":
            mesh_instance.mesh = SphereMesh.new()
            shape = SphereShape3D.new()
        "Cylinder":
            mesh_instance.mesh = CylinderMesh.new()
            shape = CylinderShape3D.new()
    var material := StandardMaterial3D.new()
    material.albedo_color = Color.from_hsv(fmod(float(objects_root.get_child_count()) * 0.17, 1.0), 0.58, 0.92)
    material.roughness = 0.48
    mesh_instance.material_override = material
    body.add_child(mesh_instance)

    var collision := CollisionShape3D.new()
    collision.shape = shape
    body.add_child(collision)
    body.set_meta("creation_type", kind)
    body.set_meta("origin_id", body.name)
    objects_root.add_child(body)
    _set_selected(body)
    status_label.text = "%s originated. Total creations: %d" % [kind, objects_root.get_child_count()]

func _select_at(screen_position: Vector2) -> void:
    var from := camera.project_ray_origin(screen_position)
    var to := from + camera.project_ray_normal(screen_position) * 1000.0
    var query := PhysicsRayQueryParameters3D.create(from, to)
    query.collide_with_areas = false
    var hit := get_world_3d().direct_space_state.intersect_ray(query)
    if hit and hit.collider is StaticBody3D and hit.collider.get_parent() == objects_root:
        _set_selected(hit.collider)
    else:
        _set_selected(null)

func _set_selected(body: StaticBody3D) -> void:
    if is_instance_valid(selected):
        var old_mesh := selected.get_child(0) as MeshInstance3D
        if old_mesh:
            var old_material := old_mesh.material_override as StandardMaterial3D
            if old_material:
                old_material.albedo_color = selected.get_meta("base_color", Color.WHITE)
    selected = body
    if is_instance_valid(selected):
        var mesh := selected.get_child(0) as MeshInstance3D
        if mesh:
            var material := mesh.material_override as StandardMaterial3D
            if material:
                selected.set_meta("base_color", material.albedo_color)
                material.albedo_color = Color(1.0, 0.88, 0.28)
        status_label.text = "Selected: %s" % selected.name
    else:
        status_label.text = "No object selected."

func _move_selected(offset: Vector3) -> void:
    if is_instance_valid(selected):
        selected.position += offset

func _scale_selected(factor: float) -> void:
    if is_instance_valid(selected):
        selected.scale = selected.scale * factor
