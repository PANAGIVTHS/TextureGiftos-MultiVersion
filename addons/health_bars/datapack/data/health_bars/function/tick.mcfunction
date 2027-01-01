# Too many bars at once would slow the server down
execute if entity @a[tag=health_bars.hit,limit=1] store result score #shown health_bars if entity @e[type=!#health_bars:hidden,tag=health_bars.shown]
execute unless score #off health_bars matches 1 at @a[tag=health_bars.hit] as @e[type=!#health_bars:hidden,distance=..128,tag=!health_bars.shown,tag=!health_bars.hidden] run function health_bars:check
tag @a remove health_bars.hit

scoreboard players add #now health_bars 1
tag @e[type=!#health_bars:hidden,tag=health_bars.hidden] remove health_bars.shown
execute as @e[type=!#health_bars:hidden,tag=health_bars.shown] at @s run function health_bars:mob
execute as @e[type=minecraft:text_display,tag=health_bars.bar] unless score @s health_bars.seen = #now health_bars run function health_bars:lost
