# Macro: {x,z}, which way the pillar is. From here down to the ground. mobs.left: how many blocks it has to climb
scoreboard players add #fall mobs.x 1
execute if score #fall mobs.x matches 60.. run return 0
$execute unless block ~ ~-1 ~ #mobs:open run return run function mobs:hollow/hide/foot_here {x:$(x),z:$(z)}
$execute positioned ~ ~-1 ~ run function mobs:hollow/hide/down {x:$(x),z:$(z)}
