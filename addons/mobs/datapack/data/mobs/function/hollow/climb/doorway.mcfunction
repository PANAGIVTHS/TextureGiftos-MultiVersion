# In a block: is this a doorway, one wide and two high?
execute unless block ~ ~ ~ #mobs:open run return fail
execute unless block ~ ~1 ~ #mobs:open run return fail
execute if block ~ ~2 ~ #mobs:open run return fail
execute if block ~ ~-1 ~ #mobs:open run return fail
execute if block ~-1 ~ ~ #mobs:open run return run function mobs:hollow/climb/doorway_side {a:"~ ~ ~-1",b:"~ ~1 ~-1",c:"~ ~ ~1",d:"~ ~1 ~1",e:"~-1 ~2 ~",f:"~1 ~2 ~",g:"~-1 ~ ~-1",h:"~-1 ~ ~1",i:"~1 ~ ~-1",j:"~1 ~ ~1",k:"~-1 ~ ~",l:"~1 ~ ~"}
return run function mobs:hollow/climb/doorway_side {a:"~-1 ~ ~",b:"~-1 ~1 ~",c:"~1 ~ ~",d:"~1 ~1 ~",e:"~ ~2 ~-1",f:"~ ~2 ~1",g:"~-1 ~ ~-1",h:"~1 ~ ~-1",i:"~-1 ~ ~1",j:"~1 ~ ~1",k:"~ ~ ~-1",l:"~ ~ ~1"}
