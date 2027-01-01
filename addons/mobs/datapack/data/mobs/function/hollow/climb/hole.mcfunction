# In a block: open, with the wall above and below, and room on both sides of the wall
execute unless block ~ ~ ~ #mobs:open run return fail
execute if block ~ ~1 ~ #mobs:open run return fail
execute if block ~ ~-1 ~ #mobs:open run return fail
execute if block ~-1 ~ ~ #mobs:open if block ~-1 ~-1 ~ #mobs:open if block ~1 ~ ~ #mobs:open if block ~1 ~-1 ~ #mobs:open run return 1
execute if block ~ ~ ~-1 #mobs:open if block ~ ~-1 ~-1 #mobs:open if block ~ ~ ~1 #mobs:open if block ~ ~-1 ~1 #mobs:open run return 1
return fail
