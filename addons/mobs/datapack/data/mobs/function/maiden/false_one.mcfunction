execute store result score #images mobs.x if entity @e[type=mannequin,tag=mobs.image,distance=..32]
execute if score #images mobs.x matches 2.. run return 0
function mobs:maiden/summon
execute as @e[type=mannequin,tag=mobs.maiden,distance=..2] if score @s phantom.id = #global phantom.uid_global run function mobs:maiden/only_mist
