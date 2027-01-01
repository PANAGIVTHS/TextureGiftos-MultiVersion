# As high as its arms go
execute positioned ~-3 ~2 ~-3 as @a[gamemode=!creative,gamemode=!spectator,dx=5,dy=6,dz=5,limit=1,sort=nearest] run tag @s add mobs.yanked
execute unless entity @a[tag=mobs.yanked] run return 0
tag @s add mobs.attacker
playsound minecraft:entity.warden.attack_impact hostile @a ~ ~ ~ 2 0.6
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^0.2 ^1.6 if block ~ ~ ~ #mobs:open run tp @a[tag=mobs.yanked,limit=1] ~ ~ ~
execute as @a[tag=mobs.yanked] run damage @s $HOLLOW_YANK minecraft:mob_attack by @e[type=mannequin,tag=mobs.attacker,limit=1]
effect give @a[tag=mobs.yanked] slowness 2 3 true
tag @s remove mobs.attacker
tag @a[tag=mobs.yanked] remove mobs.yanked
