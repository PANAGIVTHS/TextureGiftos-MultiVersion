# At whoever stands on a pillar: the four places beside it, down to the ground. The nearest one counts
execute align xyz positioned ~0.5 ~ ~0.5 unless block ~ ~-1 ~ #mobs:open run return run function mobs:hollow/hide/foot_at
execute align xyz positioned ~1.5 ~ ~0.5 unless block ~ ~-1 ~ #mobs:open run return run function mobs:hollow/hide/foot_at
execute align xyz positioned ~-0.5 ~ ~0.5 unless block ~ ~-1 ~ #mobs:open run return run function mobs:hollow/hide/foot_at
execute align xyz positioned ~0.5 ~ ~1.5 unless block ~ ~-1 ~ #mobs:open run return run function mobs:hollow/hide/foot_at
execute align xyz positioned ~0.5 ~ ~-0.5 unless block ~ ~-1 ~ #mobs:open run return run function mobs:hollow/hide/foot_at
