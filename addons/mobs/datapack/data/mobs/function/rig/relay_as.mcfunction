# Macro: {damage}
$execute if entity @a[tag=mobs.hitter,limit=1] run return run damage @e[type=mannequin,tag=mobs.hit,limit=1] $(damage) minecraft:player_attack by @a[tag=mobs.hitter,limit=1]
$damage @e[type=mannequin,tag=mobs.hit,limit=1] $(damage) minecraft:mob_attack by @e[tag=mobs.hitter,limit=1]
