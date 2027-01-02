# They may stand on the edge, with nothing right below them: then the block beside them carries them
execute unless block ~ ~-1 ~ #mobs:open run return 0
execute unless block ~1 ~-1 ~ #mobs:open positioned ~1 ~ ~ run return run function mobs:hollow/hide/again
execute unless block ~-1 ~-1 ~ #mobs:open positioned ~-1 ~ ~ run return run function mobs:hollow/hide/again
execute unless block ~ ~-1 ~1 #mobs:open positioned ~ ~ ~1 run return run function mobs:hollow/hide/again
execute unless block ~ ~-1 ~-1 #mobs:open positioned ~ ~ ~-1 run return run function mobs:hollow/hide/again
