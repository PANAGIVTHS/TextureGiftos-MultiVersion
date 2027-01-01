# From here down to the next floor
execute if block ~ ~ ~ #mobs:open unless block ~ ~-1 ~ #mobs:open run return run summon marker ~ ~ ~ {Tags:["mobs.spot"]}
scoreboard players add #fall mobs.x 1
$execute if score #fall mobs.x matches $(most).. run return 0
$execute positioned ~ ~-1 ~ run function mobs:hollow/floor {most:$(most)}
