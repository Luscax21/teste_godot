# TestRunner.gd
extends Node

# --- CARREGAR AS CENAS QUE QUEREMOS TESTAR ---
# (Verifique se esses caminhos estão corretos!)
var PlayerScene = preload("res://player.tscn")
var FakePlatformScene = preload("res://fake_platform.tscn")

# Contadores para o nosso relatório
var tests_passed = 0
var tests_failed = 0

# --- FUNÇÃO PRINCIPAL DE EXECUÇÃO ---
func _ready():
	print("--- INICIANDO TESTES (Sem Plugin) ---")

	# Executa todos os 5 testes unitários
	run_test(test_player_dies_after_taking_damage)
	run_test(test_player_score_increases)
	run_test(test_powerup_inverts_controls_flag)
	run_test(test_wall_jump_applies_velocity)
	run_test(test_fake_platform_breaks)

	print("---------------------------------")
	print("--- RELATÓRIO FINAL ---")
	print("Total de Testes Executados: 5")
	print("Testes que Passaram: ", tests_passed)
	print("Testes que Falharam: ", tests_failed)
	print("---------------------------------")
	
	# Sai do jogo automaticamente após rodar os testes
	get_tree().quit()


# --- NOSSA BIBLIOTECA DE TESTES (NÃO MODIFICAR) ---
func assert_true(condition, message):
	if condition == true:
		tests_passed += 1
		print("  [PASSOU] ", message)
	else:
		tests_failed += 1
		print("  [FALHOU] ", message)

func assert_false(condition, message):
	if condition == false:
		tests_passed += 1
		print("  [PASSOU] ", message)
	else:
		tests_failed += 1
		print("  [FALHOU] ", message)

func run_test(test_function: Callable):
	print("Executando: ", test_function.get_method())
	test_function.call()


# --- NOSSOS 5 TESTES UNITÁRIOS ---

# Teste 1: Se o jogador morre ao tomar dano
func test_player_dies_after_taking_damage():
	var player = PlayerScene.instantiate()
	
	assert_false(player.is_dead, "O jogador não deveria começar morto.")
	player.take_damage()
	assert_true(player.is_dead, "O jogador deveria estar morto após take_damage().")
	
	player.queue_free()

# Teste 2: Se a pontuação do jogador aumenta
func test_player_score_increases():
	var player = PlayerScene.instantiate()
	player.score = 0
	
	player.add_score(10)
	
	if player.score == 10:
		assert_true(true, "Pontuação foi para 10.")
	else:
		assert_true(false, "Pontuação falhou em ser 10.")
		
	player.queue_free()

# Teste 3: Se o power-up de inversão é aplicado
func test_powerup_inverts_controls_flag():
	var player = PlayerScene.instantiate()
	
	assert_false(player.controls_inverted, "Controles não deveriam começar invertidos.")
	player.apply_inversion()
	assert_true(player.controls_inverted, "Controles deveriam estar invertidos agora.")
	
	player.queue_free()

# Teste 4: Se o pulo na parede aplica a velocidade correta
func test_wall_jump_applies_velocity():
	var player = PlayerScene.instantiate()
	
	# Simula pulo em uma parede à direita (wall_direction = -1 para empurrar para esquerda)
	player.perform_wall_jump(-1)
	
	assert_true(player.velocity.y == player.JUMP_VELOCITY, "Velocidade Y do pulo na parede está correta.")
	assert_true(player.velocity.x == -player.WALL_JUMP_PUSHBACK, "Velocidade X do pulo na parede está correta.")

	player.queue_free()

# Teste 5: Se a plataforma falsa quebra
func test_fake_platform_breaks():
	var platform = FakePlatformScene.instantiate()
	
	assert_false(platform.is_broken, "Plataforma não deveria começar quebrada.")
	platform.break_platform()
	assert_true(platform.is_broken, "Plataforma deveria estar quebrada.")
	
	platform.queue_free()
