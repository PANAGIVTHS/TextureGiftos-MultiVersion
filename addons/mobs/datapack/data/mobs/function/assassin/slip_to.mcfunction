# Macro: {far}. Free all the way there, with ground to stand on?
execute unless block ^ ^ ^1 #mobs:open run return 0
execute unless block ^ ^1 ^1 #mobs:open run return 0
execute unless block ^ ^ ^2 #mobs:open run return 0
execute unless block ^ ^1 ^2 #mobs:open run return 0
execute unless block ^ ^ ^3 #mobs:open run return 0
execute unless block ^ ^1 ^3 #mobs:open run return 0
execute unless block ^ ^ ^4 #mobs:open run return 0
execute unless block ^ ^1 ^4 #mobs:open run return 0
execute if score #near mobs.x matches 0 positioned ^ ^ ^5 unless block ~ ~ ~ #mobs:open run return 0
execute if score #near mobs.x matches 0 positioned ^ ^ ^6 unless block ~ ~ ~ #mobs:open run return 0
$execute positioned ^ ^ ^$(far) unless block ~ ~ ~ #mobs:open run return 0
$execute positioned ^ ^ ^$(far) unless block ~ ~1 ~ #mobs:open run return 0
$execute positioned ^ ^ ^$(far) if block ~ ~-1 ~ #mobs:open run return 0
scoreboard players set #moved mobs.x 1
$execute positioned ^ ^ ^$(far) run tp @e[tag=mobs.new_mob] ~ ~ ~
