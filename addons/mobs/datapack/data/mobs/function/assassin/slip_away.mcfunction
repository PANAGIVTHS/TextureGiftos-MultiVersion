# To somewhere else at once: the first free spot, 7 blocks away or less. Away from the player if it can, never through a wall
tag @s add mobs.new_mob
scoreboard players operation #new mobs.id = @s phantom.id
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..3] if score @s phantom.id = #new mobs.id run tag @s add mobs.new_mob
scoreboard players set #moved mobs.x 0
scoreboard players set #near mobs.x 0
execute if score #moved mobs.x matches 0 facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..32] feet rotated ~180 0 run function mobs:assassin/slip_to {far:7}
execute if score #moved mobs.x matches 0 facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..32] feet rotated ~135 0 run function mobs:assassin/slip_to {far:7}
execute if score #moved mobs.x matches 0 facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..32] feet rotated ~-135 0 run function mobs:assassin/slip_to {far:7}
execute if score #moved mobs.x matches 0 facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..32] feet rotated ~90 0 run function mobs:assassin/slip_to {far:7}
execute if score #moved mobs.x matches 0 facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..32] feet rotated ~-90 0 run function mobs:assassin/slip_to {far:7}
execute if score #moved mobs.x matches 0 facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..32] feet rotated ~45 0 run function mobs:assassin/slip_to {far:7}
execute if score #moved mobs.x matches 0 facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..32] feet rotated ~-45 0 run function mobs:assassin/slip_to {far:7}
scoreboard players set #near mobs.x 1
execute if score #moved mobs.x matches 0 facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..32] feet rotated ~180 0 run function mobs:assassin/slip_to {far:4}
execute if score #moved mobs.x matches 0 facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..32] feet rotated ~135 0 run function mobs:assassin/slip_to {far:4}
execute if score #moved mobs.x matches 0 facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..32] feet rotated ~-135 0 run function mobs:assassin/slip_to {far:4}
execute if score #moved mobs.x matches 0 facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..32] feet rotated ~90 0 run function mobs:assassin/slip_to {far:4}
execute if score #moved mobs.x matches 0 facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..32] feet rotated ~-90 0 run function mobs:assassin/slip_to {far:4}
execute if score #moved mobs.x matches 0 facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..32] feet rotated ~45 0 run function mobs:assassin/slip_to {far:4}
execute if score #moved mobs.x matches 0 facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..32] feet rotated ~-45 0 run function mobs:assassin/slip_to {far:4}
tag @e[tag=mobs.new_mob] remove mobs.new_mob
