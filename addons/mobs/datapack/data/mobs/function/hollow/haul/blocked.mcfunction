execute store result score #grief mobs.x run gamerule mob_griefing
execute at @n[type=marker,tag=mobs.hole] positioned ~ ~3 ~ if score #grief mobs.x matches 1 run function mobs:hollow/tear/block
execute at @n[type=marker,tag=mobs.hole] unless block ~ ~3 ~ #mobs:open run function mobs:hollow/haul/let_go
