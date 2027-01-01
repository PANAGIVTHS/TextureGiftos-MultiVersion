# As somebody asleep, at them: where can it stand right next to the bed?
execute align xyz positioned ~1.5 ~ ~0.5 if function mobs:hollow/bed/room run return run summon marker ~ ~ ~ {Tags:["mobs.spot"]}
execute align xyz positioned ~-0.5 ~ ~0.5 if function mobs:hollow/bed/room run return run summon marker ~ ~ ~ {Tags:["mobs.spot"]}
execute align xyz positioned ~0.5 ~ ~1.5 if function mobs:hollow/bed/room run return run summon marker ~ ~ ~ {Tags:["mobs.spot"]}
execute align xyz positioned ~0.5 ~ ~-0.5 if function mobs:hollow/bed/room run return run summon marker ~ ~ ~ {Tags:["mobs.spot"]}
