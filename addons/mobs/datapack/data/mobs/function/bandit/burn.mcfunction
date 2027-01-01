damage @s 2 minecraft:mob_attack by @n[type=mannequin,tag=mobs.bandit,distance=..6]
data merge entity @s {Fire:80s}
execute if entity @s[type=player] run effect give @s blindness 1 0 true
