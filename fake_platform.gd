# FakePlatform.gd
extends StaticBody2D

var is_broken = false

func break_platform():
	is_broken = true
	# No jogo real, você também desativaria a colisão aqui.
	# Ex: $CollisionShape2D.disabled = true
