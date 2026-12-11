extends Node2D

var pickupArea
@export var weaponName = "None"

func _ready() -> void:
	pickupArea = get_node("PickupArea")
	
func DestroyWeapon():
	queue_free()

func _process(delta: float) -> void:
	if pickupArea.get_overlapping_bodies().size() > 0:
		for body in pickupArea.get_overlapping_bodies():
			if body.name == "Player":
				body.WeaponPickup(self)
