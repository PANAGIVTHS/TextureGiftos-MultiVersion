# Runs as a player, right after their attack hurt something
advancement revoke @s only runes:attack
execute unless items entity @s weapon.mainhand * run return 0
execute store result score #now runes run time query gametime
scoreboard players operation #wait runes = #now runes
scoreboard players operation #wait runes -= @s runes.last
# The other mobs of a sweep come in the same tick
execute if score #wait runes matches 0 run return 0
scoreboard players operation @s runes.last = #now runes
function runes:held
execute if score #has runes matches 0 run return 0
function runes:stats
# Hits that came too fast are weak in Minecraft, so they get no crit and no effect
scoreboard players set #needed runes 1600
scoreboard players operation #needed runes /= #rate runes
execute if score #wait runes < #needed runes run return 0
# Hitting while falling adds crit chance. Minecraft wants 90% of the time between two hits.
scoreboard players set #jump runes 0
scoreboard players set #needed runes 1800
scoreboard players operation #needed runes /= #rate runes
execute if score #wait runes >= #needed runes if predicate runes:in_air store result score #jump runes run data get entity @s fall_distance 100
execute if score #jump runes matches 1.. run scoreboard players set #jump runes 1
execute if score #jump runes matches 1 run scoreboard players operation #crit_chance runes += #jump_chance runes
function runes:hit/owner
scoreboard players set #found runes 0
execute at @s as @e[distance=..9,type=!minecraft:item,nbt={HurtTime:10s},sort=nearest] run function runes:hit/check
# A mob that was still protected, for example from burning, does not flash red. Then it is the one
# in front of the player.
scoreboard players set #steps runes 0
execute if score #found runes matches 0 at @s anchored eyes positioned ^ ^ ^0.5 run function runes:hit/look
tag @s remove runes.me
