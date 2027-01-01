# As what walks: how strong the blow is, and when its arm is ready again
execute if predicate phantom:falling run scoreboard players set #crit mobs.x 1
execute store result storage mobs: blow.damage double 0.01 run attribute @s attack_damage get 100
execute if score #crit mobs.x matches 1 store result storage mobs: blow.damage double 0.015 run attribute @s attack_damage get 100
execute store result score @s phantom.click_cd run random value 14..28
