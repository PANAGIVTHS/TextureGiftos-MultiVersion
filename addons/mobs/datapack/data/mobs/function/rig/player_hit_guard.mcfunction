# As a knight behind its shield that was just hit with an axe
scoreboard players set #mine mobs.x 0
execute on attacker if entity @s[tag=mobs.hitter] run scoreboard players set #mine mobs.x 1
execute if score #mine mobs.x matches 1 run function mobs:knight/break_guard
