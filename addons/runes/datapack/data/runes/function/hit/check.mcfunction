execute if score #found runes matches 1 run return 0
execute on attacker if entity @s[tag=runes.me] run scoreboard players set #found runes 1
execute if score #found runes matches 1 run tag @s add runes.target
execute if score #found runes matches 1 if score #full runes matches 1 at @s run function runes:hit/target
