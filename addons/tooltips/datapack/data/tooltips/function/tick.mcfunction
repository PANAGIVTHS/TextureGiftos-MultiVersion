# Four times per second is enough for items that were just renamed
scoreboard players add #clock tooltips 1
execute if score #clock tooltips matches 5.. as @a run function tooltips:player
execute if score #clock tooltips matches 5.. run scoreboard players set #clock tooltips 0
