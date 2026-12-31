# Runs as a player, right after their attack hurt something
# How far away the mob is, times 100. The advancement knows it even if this hit killed the mob.
$ATTACK_AWAY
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
execute unless score #wait runes matches 0..100 run scoreboard players set #wait runes 100
scoreboard players set #needed runes 1600
scoreboard players operation #needed runes /= #rate runes
scoreboard players set #full runes 1
execute if score #wait runes < #needed runes run scoreboard players set #full runes 0
execute if score #full runes matches 0 run scoreboard players set #crit_chance runes 0
execute if score #full runes matches 0 run scoreboard players set #status_chance runes 0
# How strong this hit is in percent, like in Minecraft: 20 + 80 x (charged part) squared
scoreboard players operation #charge runes = #wait runes
scoreboard players operation #charge runes *= #2 runes
scoreboard players add #charge runes 1
scoreboard players operation #charge runes *= #rate runes
scoreboard players operation #charge runes /= #40 runes
execute if score #charge runes matches 100.. run scoreboard players set #charge runes 100
scoreboard players operation #charge runes *= #charge runes
scoreboard players operation #charge runes *= #80 runes
scoreboard players operation #charge runes /= #10000 runes
scoreboard players add #charge runes 20
# Hitting while falling adds crit chance. Minecraft wants 90% of the time between two hits.
scoreboard players set #jump runes 0
scoreboard players set #needed runes 1800
scoreboard players operation #needed runes /= #rate runes
execute if score #wait runes >= #needed runes if predicate runes:in_air store result score #jump runes run data get entity @s fall_distance 100
execute if score #jump runes matches 1.. run scoreboard players set #jump runes 1
execute if score #jump runes matches 1 run scoreboard players operation #crit_chance runes += #jump_chance runes
function runes:hit/owner
# The mob that was hit: the one the player looks at, else the nearest one that flashes red. Mobs
# that were still protected, for example from burning, do not flash.
scoreboard players set #found runes 0
scoreboard players set #steps runes 0
execute at @s anchored eyes positioned ^ ^ ^0.2 run function runes:hit/aim
execute if score #found runes matches 0 at @s as @e[distance=..12,type=!minecraft:item,nbt={HurtTime:10s},sort=nearest] run function runes:hit/check
scoreboard players set #steps runes 0
execute if score #found runes matches 0 at @s anchored eyes positioned ^ ^ ^0.5 run function runes:hit/look
# For other addons, also after weak hits. Runs as the player; the mob has the tag
# runes.target if it is still alive. #away is how far away it is, times 100, rounded up.
execute at @s run function #runes:hit
tag @e[tag=runes.target] remove runes.target
tag @s remove runes.me
