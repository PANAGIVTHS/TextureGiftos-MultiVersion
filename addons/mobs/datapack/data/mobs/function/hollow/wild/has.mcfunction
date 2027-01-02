# As a player with a Hollow: is its home near #px and #pz?
scoreboard players operation #dx mobs.x = @s mobs.mine_x
scoreboard players operation #dz mobs.x = @s mobs.mine_z
scoreboard players operation #dx mobs.x -= #px mobs.x
scoreboard players operation #dz mobs.x -= #pz mobs.x
execute if score #dx mobs.x matches -$HOLLOW_LAND..$HOLLOW_LAND if score #dz mobs.x matches -$HOLLOW_LAND..$HOLLOW_LAND run scoreboard players set #has mobs.x 1
