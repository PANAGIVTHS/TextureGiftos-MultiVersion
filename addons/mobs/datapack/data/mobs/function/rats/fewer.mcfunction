execute store result score #health mobs.x run data get entity @s Health
execute if score #health mobs.x matches ..12 unless entity @s[tag=mobs.lost5] run function mobs:rats/lose {rat:5}
execute if score #health mobs.x matches ..9 unless entity @s[tag=mobs.lost4] run function mobs:rats/lose {rat:4}
execute if score #health mobs.x matches ..6 unless entity @s[tag=mobs.lost3] run function mobs:rats/lose {rat:3}
execute if score #health mobs.x matches ..3 unless entity @s[tag=mobs.lost2] run function mobs:rats/lose {rat:2}
