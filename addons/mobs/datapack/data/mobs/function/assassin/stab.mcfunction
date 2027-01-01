swing @s mainhand
tag @s add mobs.attacker
execute as @p[gamemode=!creative,gamemode=!spectator,distance=..2.6] run damage @s $ASSASSIN_BACKSTAB minecraft:mob_attack by @e[type=mannequin,tag=mobs.attacker,limit=1]
tag @s remove mobs.attacker
playsound minecraft:entity.player.attack.crit hostile @a ~ ~ ~ 1 0.8
