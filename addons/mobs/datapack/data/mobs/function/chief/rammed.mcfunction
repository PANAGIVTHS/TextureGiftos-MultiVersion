damage @s 5 minecraft:mob_attack by @n[type=mannequin,tag=mobs.attacker]
effect give @s slowness 2 3 true
execute at @s run playsound minecraft:item.shield.block hostile @a ~ ~ ~ 1.2 0.5
execute if entity @s[type=player] at @s facing entity @n[type=mannequin,tag=mobs.chief] feet rotated ~180 0 run function mobs:more/blown
