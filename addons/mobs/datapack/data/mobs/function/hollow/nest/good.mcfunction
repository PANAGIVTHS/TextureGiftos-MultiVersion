# Room to stand, on the ground, and a trunk beside it
execute if block ~ ~-1 ~ #minecraft:leaves run return fail
execute unless block ~ ~1 ~ #mobs:open run return fail
execute unless block ~ ~2 ~ #mobs:open run return fail
execute unless block ~ ~3 ~ #mobs:open run return fail
execute if block ~ ~ ~ #minecraft:climbable run return fail
execute if block ~2 ~1 ~ #minecraft:logs run return 1
execute if block ~-2 ~1 ~ #minecraft:logs run return 1
execute if block ~ ~1 ~2 #minecraft:logs run return 1
execute if block ~ ~1 ~-2 #minecraft:logs run return 1
return fail
