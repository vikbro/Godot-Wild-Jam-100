class_name Heal

extends Node

func Selected(strength:int)->void:
	Wheel.instance.playerStats.Heal(strength)
