$summon evoker_fangs ~ ~ ~ {Warmup:$(wait),Tags:["mobs.new_shot"]}
data modify entity @e[type=evoker_fangs,tag=mobs.new_shot,limit=1] Owner set from entity @e[type=mannequin,tag=mobs.attacker,limit=1] UUID
particle minecraft:soul ~ ~0.2 ~ 0.2 0 0.2 0.01 3
tag @e[type=evoker_fangs,tag=mobs.new_shot] remove mobs.new_shot
