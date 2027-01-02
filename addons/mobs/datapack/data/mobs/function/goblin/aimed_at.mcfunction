# As a player, at it: does it look at the goblin with mobs.dodger? Macro: {off}, how far beside it still counts
$execute anchored eyes facing entity @e[tag=mobs.dodger,limit=1] eyes anchored feet positioned ^ ^ ^1 rotated as @s positioned ^ ^ ^-1 if entity @s[distance=..$(off)] run scoreboard players set #aimed mobs.x 1
