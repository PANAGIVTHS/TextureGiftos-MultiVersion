# As a new mob with a model. Macro: {width}, in widths of the smallest magma cube, and {part}: chest or legs. The body is too thin for its model:
# this invisible cube around the chest takes hits for it. It is a real mob, so every weapon does its usual damage.
# It appears in the ground and stays there for its first ticks, see box_tick: as it lands, it throws up sparks
$summon magma_cube ~ ~-9 ~ {Size:0,NoAI:1b,Silent:1b,NoGravity:1b,PersistenceRequired:1b,Health:1024f,Team:"phantom_bodies",DeathLootTable:"minecraft:empty",Tags:["mobs.box","mobs.box_$(part)","mobs.mob","mobs.new_box","health_bars.hidden","damage_numbers.hidden","phantom_unnoticed"],attributes:[{id:"minecraft:scale",base:$(width)},{id:"minecraft:max_health",base:1024},{id:"minecraft:armor",base:0},{id:"minecraft:knockback_resistance",base:1}],active_effects:[{id:"minecraft:invisibility",amplifier:0,duration:-1,show_particles:0b,show_icon:0b}]}
scoreboard players operation @e[type=magma_cube,tag=mobs.new_box] mobs.id = @s mobs.id
scoreboard players operation @e[type=magma_cube,tag=mobs.new_box] mobs.seen = #now mobs.time
scoreboard players set @e[type=magma_cube,tag=mobs.new_box] mobs.time 0
tag @e[type=magma_cube,tag=mobs.new_box] remove mobs.new_box
