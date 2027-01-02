# Macro: {x,y,z}
$execute unless loaded $(x) $(y) $(z) run return 0
$execute positioned $(x) $(y) $(z) align xz positioned ~0.5 ~ ~0.5 run function mobs:hollow/nest/try
$execute unless entity @e[type=marker,tag=mobs.spot] positioned $(x) $(y) $(z) align xz positioned ~0.5 ~ ~0.5 run summon marker ~ ~ ~ {Tags:["mobs.spot"]}
