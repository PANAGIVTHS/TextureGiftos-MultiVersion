# As somebody of the group: if theirs lives near, it is also that of who asks
function mobs:hollow/wild/has
execute unless score #has mobs.x matches 1 run return 0
scoreboard players operation @a[tag=mobs.asks] mobs.mine = @s mobs.mine
scoreboard players operation @a[tag=mobs.asks] mobs.mine_x = @s mobs.mine_x
scoreboard players operation @a[tag=mobs.asks] mobs.mine_z = @s mobs.mine_z
scoreboard players operation @a[tag=mobs.asks] mobs.mine_hp = @s mobs.mine_hp
