extends Node
class_name PartySpawner

static func configure_player(p: Node, name_: String, color: Color,
		left: String, right: String, up: String, down: String, interact: String) -> void:
	p.name = name_
	p.left_action = left
	p.right_action = right
	p.up_action = up
	p.down_action = down
	p.interact_action = interact

	var body_poly := p.get_node("BodyPoly") as Polygon2D
	body_poly.color = color
