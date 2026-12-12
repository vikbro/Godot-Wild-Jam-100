class_name DamageSelf

extends Node

func Selected(strength:int)->void:
	Wheel.instance.playerStats.TakeDamage(strength)
