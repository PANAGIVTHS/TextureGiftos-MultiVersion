# Where the bar belongs
execute as @e[type=minecraft:text_display,tag=health_bars.bar,distance=..2] if score @s health_bars.id = #id health_bars run function health_bars:bar
# Look further away only if the mob moved very fast
execute if score #found health_bars matches 0 as @e[type=minecraft:text_display,tag=health_bars.bar,distance=..32] if score @s health_bars.id = #id health_bars run function health_bars:bar
