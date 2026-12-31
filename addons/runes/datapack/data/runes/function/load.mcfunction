# Numbers used in calculations, such as #damage
scoreboard objectives add runes dummy
# Tick of a player's last hit
scoreboard objectives add runes.last dummy
# Links an effect to the player who caused it
scoreboard objectives add runes.id dummy
scoreboard objectives add runes.owner dummy
# Ticks left of each effect, its damage per second times 100, and damage that waits to be done
$EFFECT_SCORES
scoreboard objectives add runes.waiting dummy
# When a mob was last hit by the sword, and when waiting damage is done
scoreboard objectives add runes.hit_at dummy
scoreboard objectives add runes.due dummy
scoreboard players set #2 runes 2
scoreboard players set #10 runes 10
scoreboard players set #16 runes 16
scoreboard players set #20 runes 20
scoreboard players set #40 runes 40
scoreboard players set #80 runes 80
scoreboard players set #100 runes 100
scoreboard players set #1000 runes 1000
scoreboard players set #10000 runes 10000
$DATA
function runes:admin/apply
scoreboard players set #opened runes 0
execute store result score #opened runes run function runes:opened
execute if score #opened runes matches 0 run tellraw @a {"text":"Runes: close this world and open it again (or restart the server) to finish the installation.","color":"gold"}
