# In a block: one high, on the ground, with room for it on both sides
execute unless block ~ ~ ~ #mobs:open run return fail
execute if block ~ ~1 ~ #mobs:open run return fail
execute if block ~ ~-1 ~ #mobs:open run return fail
execute if block ~-1 ~ ~ #mobs:open if block ~-1 ~1 ~ #mobs:open unless block ~-1 ~-1 ~ #mobs:open if block ~1 ~ ~ #mobs:open if block ~1 ~1 ~ #mobs:open unless block ~1 ~-1 ~ #mobs:open run return 1
execute if block ~ ~ ~-1 #mobs:open if block ~ ~1 ~-1 #mobs:open unless block ~ ~-1 ~-1 #mobs:open if block ~ ~ ~1 #mobs:open if block ~ ~1 ~1 #mobs:open unless block ~ ~-1 ~1 #mobs:open run return 1
return fail
