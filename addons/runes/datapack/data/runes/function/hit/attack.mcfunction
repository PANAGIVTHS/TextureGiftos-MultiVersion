# Runs as a player, right after their attack hurt something
advancement revoke @s only runes:attack
execute unless items entity @s weapon.mainhand *[custom_data~{tenryu_sword:1b}] run return 0
execute if items entity @s weapon.mainhand *[custom_data~{tenryu:"bare"}] run return 0
execute store result score #now runes run time query gametime
scoreboard players operation #wait runes = #now runes
scoreboard players operation #wait runes -= @s runes.last
# The other mobs of a sweep come in the same tick
execute if score #wait runes matches 0 run return 0
scoreboard players operation @s runes.last = #now runes
data modify storage runes: sword set from entity @s SelectedItem.components."minecraft:custom_data"
function runes:stats
# Hits that came too fast are weak in Minecraft, so they get no crit and no effect
scoreboard players operation #needed runes = #1000 runes
scoreboard players operation #needed runes /= #speed runes
execute if score #wait runes < #needed runes run return 0
function runes:hit/owner
scoreboard players set #found runes 0
execute at @s as @e[distance=..9,type=!minecraft:item,nbt={HurtTime:10s},sort=nearest] run function runes:hit/check
# A mob that was still protected, for example from burning, does not flash red. Then it is the one
# in front of the player.
scoreboard players set #steps runes 0
execute if score #found runes matches 0 at @s anchored eyes positioned ^ ^ ^0.5 run function runes:hit/look
tag @s remove runes.me
