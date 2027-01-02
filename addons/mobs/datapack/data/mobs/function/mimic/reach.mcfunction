# As a player whose arm is longer because of a mimic: still looking at it?
scoreboard players set @s mobs.chest 3
execute anchored eyes facing entity @e[tag=mobs.dodger,limit=1] feet anchored feet positioned ^ ^ ^1 rotated as @s positioned ^ ^ ^-1 unless entity @s[distance=..0.5] run function mobs:mimic/reach_end
