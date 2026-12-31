# Runs as a mob that the cut has hurt. Minecraft uses Knockback and Fire Aspect only for the mob that
# was clicked, so this does the same for the others. Datapacks cannot push or burn players, and
# writing data to the Ender Dragon would disturb its flight.
execute if entity @s[type=minecraft:player] run return 0
execute if entity @s[type=minecraft:ender_dragon] run return 0
execute unless data entity @s HurtTime run return 0
data modify storage dragonslayer: mob set value {}
execute if score #knockback dragonslayer matches 1.. run function dragonslayer:cut/push
# Something that burns longer already keeps burning
execute store result score #part dragonslayer run data get entity @s Fire
execute if score #fire dragonslayer > #part dragonslayer store result storage dragonslayer: mob.Fire short 1 run scoreboard players get #fire dragonslayer
data modify entity @s {} merge from storage dragonslayer: mob
