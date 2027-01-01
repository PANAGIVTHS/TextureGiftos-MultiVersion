# Macro: {damage}
$execute as @e[tag=mobs.struck,distance=..6] run damage @s $(damage) minecraft:mob_attack by @e[type=mannequin,tag=mobs.attacker,limit=1]
