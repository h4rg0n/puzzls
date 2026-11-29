#this is ai slop code
extends MeshInstance3D

@export var count_x := 2:
	set(value):
		count_x = value
		generate_mesh()

@export var count_z := 2:
	set(value):
		count_z = value
		generate_mesh()
		
@export var stud_width := 0.8:
	set(value):
		stud_width = value
		generate_mesh()

@export var stud_height := 0.15:
	set(value):
		stud_height = value
		generate_mesh()


@export var offset := Vector2.ZERO:
	set(value):
		offset = value
		generate_mesh()


func _ready():
	generate_mesh()


func generate_mesh():
	var st = SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)

	var half = stud_width / 2.0

	for x in range(count_x):
		for y in range(count_z):
			var center = Vector2(
				(x - (count_x - 1) / 2.0) * 1 + offset.x,
				(y - (count_z - 1) / 2.0) * 1 + offset.y
			)

			add_box(st, center, half)

	mesh = st.commit()


func add_box(st, center, half):
	var x0 = center.x - half
	var x1 = center.x + half
	var z0 = center.y - half
	var z1 = center.y + half

	var y0 = 0.0
	var y1 = stud_height

	# Top (+Y)
	quad(st,
		Vector3(x0, y1, z0),
		Vector3(x1, y1, z0),
		Vector3(x1, y1, z1),
		Vector3(x0, y1, z1),
		Vector3.UP
	)

	# Bottom (-Y)
	quad(st,
		Vector3(x0, y0, z1),
		Vector3(x1, y0, z1),
		Vector3(x1, y0, z0),
		Vector3(x0, y0, z0),
		Vector3.DOWN
	)

	# Front (-Z)
	quad_reversed(st,
		Vector3(x1, y0, z0),
		Vector3(x0, y0, z0),
		Vector3(x0, y1, z0),
		Vector3(x1, y1, z0),
		Vector3.FORWARD
	)

	# Back (+Z)
	quad_reversed(st,
		Vector3(x0, y0, z1),
		Vector3(x1, y0, z1),
		Vector3(x1, y1, z1),
		Vector3(x0, y1, z1),
		Vector3.BACK
	)

	# Left (-X)
	quad_reversed(st,
		Vector3(x0, y0, z0),
		Vector3(x0, y0, z1),
		Vector3(x0, y1, z1),
		Vector3(x0, y1, z0),
		Vector3.LEFT
	)

	# Right (+X)
	quad_reversed(st,
		Vector3(x1, y0, z1),
		Vector3(x1, y0, z0),
		Vector3(x1, y1, z0),
		Vector3(x1, y1, z1),
		Vector3.RIGHT
	)


func quad(st, a, b, c, d, normal):
	st.set_normal(normal)
	st.add_vertex(a)

	st.set_normal(normal)
	st.add_vertex(b)

	st.set_normal(normal)
	st.add_vertex(c)

	st.set_normal(normal)
	st.add_vertex(a)

	st.set_normal(normal)
	st.add_vertex(c)

	st.set_normal(normal)
	st.add_vertex(d)

func quad_reversed(st, a, b, c, d, normal):
	st.set_normal(normal)
	st.add_vertex(a)

	st.set_normal(normal)
	st.add_vertex(c)

	st.set_normal(normal)
	st.add_vertex(b)

	st.set_normal(normal)
	st.add_vertex(a)

	st.set_normal(normal)
	st.add_vertex(d)

	st.set_normal(normal)
	st.add_vertex(c)
