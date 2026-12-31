scoreboard objectives add dragonslayer dummy
# When a player's last cut was
scoreboard objectives add dragonslayer.cut_at dummy
# Per block of reach, times 10000: size of the picture, and where its middle is
scoreboard players set #scale dragonslayer $LOOK_SCALE
scoreboard players set #ahead dragonslayer $LOOK_AHEAD
scoreboard players set #up dragonslayer 1500
# How the wide cut looks: from settings.json, unless an admin chose another one
data modify storage dragonslayer: looks set value $LOOKS
data modify storage dragonslayer: look.name set value "$DEFAULT_LOOK"
data modify storage dragonslayer: look.name set from storage dragonslayer: chosen_look
scoreboard players set #opened dragonslayer 0
execute store result score #opened dragonslayer run function dragonslayer:opened
execute if score #opened dragonslayer matches 0 run tellraw @a {"text":"Dragonslayer: close this world and open it again (or restart the server) to finish the installation.","color":"gold"}
