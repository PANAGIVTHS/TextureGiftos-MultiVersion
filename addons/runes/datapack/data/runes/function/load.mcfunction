# Numbers used in calculations, such as #damage
scoreboard objectives add runes dummy
# Tick of a player's last hit
scoreboard objectives add runes.last dummy
# Links an effect to the player who caused it
scoreboard objectives add runes.id dummy
scoreboard objectives add runes.owner dummy
# Ticks left of each effect, and its damage per second times 100
$EFFECT_SCORES
scoreboard players set #2 runes 2
scoreboard players set #10 runes 10
scoreboard players set #16 runes 16
scoreboard players set #20 runes 20
scoreboard players set #100 runes 100
scoreboard players set #1000 runes 1000
$DATA
