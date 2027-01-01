# As what flew, at it, where it came down
execute if entity @s[tag=mobs.shot_web] as @e[distance=..1.8,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $SPIDER_WEB minecraft:mob_projectile by @n[type=mannequin,tag=mobs.spider,distance=..64]
execute if entity @s[tag=mobs.shot_web] as @e[distance=..1.8,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] at @s run function mobs:shots/webbed
execute if entity @s[tag=mobs.shot_venom] as @e[distance=..1.8,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $BROOD_VENOM minecraft:mob_projectile by @n[type=mannequin,tag=mobs.brood,distance=..64]
execute if entity @s[tag=mobs.shot_venom] run effect give @e[distance=..1.8,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] poison 5 0
execute if entity @s[tag=mobs.shot_soul] as @e[distance=..2.4,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $WARDEN_SOUL minecraft:mob_projectile by @n[type=mannequin,tag=mobs.warden,distance=..64]
execute if entity @s[tag=mobs.shot_soul] run effect give @e[distance=..2.4,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] wither 3 0
execute if entity @s[tag=mobs.shot_slag] as @e[distance=..2.4,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $WYRM_SLAG minecraft:mob_projectile by @n[type=mannequin,tag=mobs.wyrm,distance=..64]
execute if entity @s[tag=mobs.shot_slag] as @e[distance=..2.4,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run data merge entity @s {Fire:60s}
execute if entity @s[tag=mobs.shot_ember] as @e[distance=..1.6,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $GARGOYLE_EMBER minecraft:mob_projectile by @n[type=mannequin,tag=mobs.gargoyle,distance=..64]
execute if entity @s[tag=mobs.shot_spear] as @e[distance=..1.6,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $RIDER_SPEAR minecraft:mob_projectile by @n[type=mannequin,tag=mobs.rider,distance=..64]
execute if entity @s[tag=mobs.shot_shard] as @e[distance=..1.4,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $GARGOYLE_EMBER minecraft:mob_projectile by @n[type=mannequin,tag=mobs.gargoyle,distance=..64]
execute if entity @s[tag=mobs.shot_axe] as @e[distance=..1.5,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $CHIEF_AXE minecraft:mob_projectile by @n[type=mannequin,tag=mobs.chief,distance=..64]
execute if entity @s[tag=mobs.shot_axe_big] as @e[distance=..1.7,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $HEADSMAN_AXE minecraft:mob_projectile by @n[type=mannequin,tag=mobs.headsman,distance=..64]
execute if entity @s[tag=mobs.shot_skull] as @e[distance=..1.6,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $DIGGER_SKULL minecraft:mob_projectile by @n[type=mannequin,tag=mobs.digger,distance=..64]
execute if entity @s[tag=mobs.shot_pumpkin] as @e[distance=..2.2,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $SCARECROW_PUMPKIN minecraft:mob_projectile by @n[type=mannequin,tag=mobs.scarecrow,distance=..64]
execute if entity @s[tag=mobs.shot_skull] run effect give @e[distance=..1.8,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] darkness 4 0 true
execute if entity @s[tag=mobs.shot_skull] run playsound minecraft:block.bone_block.break hostile @a ~ ~ ~ 1.2 0.8
execute if entity @s[tag=mobs.shot_skull] run particle minecraft:block{block_state:"minecraft:bone_block"} ~ ~ ~ 0.2 0.2 0.2 0.1 24
execute if entity @s[tag=mobs.shot_pumpkin] run function mobs:shots/pumpkin
execute if entity @s[type=item_display,tag=!mobs.shot_pumpkin,tag=!mobs.shot_skull] run playsound minecraft:item.trident.hit_ground hostile @a ~ ~ ~ 1.2 0.6
execute if entity @s[tag=mobs.shot_web] run playsound minecraft:block.cobweb.place hostile @a ~ ~ ~ 1 0.8
execute if entity @s[tag=mobs.shot_web] run particle minecraft:item_cobweb ~ ~ ~ 0.4 0.4 0.4 0.08 25
execute if entity @s[tag=mobs.shot_venom] run playsound minecraft:entity.slime.squish_small hostile @a ~ ~ ~ 1 0.7
execute if entity @s[tag=mobs.shot_venom] run particle minecraft:item_slime ~ ~ ~ 0.3 0.3 0.3 0.1 12
execute if entity @s[tag=mobs.shot_soul] run playsound minecraft:entity.vex.death hostile @a ~ ~ ~ 1 0.5
execute if entity @s[tag=mobs.shot_soul] run particle minecraft:soul_fire_flame ~ ~ ~ 0.4 0.4 0.4 0.12 50
execute if entity @s[tag=mobs.shot_slag] run playsound minecraft:block.lava.extinguish hostile @a ~ ~ ~ 1 0.7
execute if entity @s[tag=mobs.shot_slag] run particle minecraft:lava ~ ~ ~ 0.4 0.3 0.4 0 16
execute if entity @s[tag=mobs.shot_spear] run playsound minecraft:item.trident.hit_ground hostile @a ~ ~ ~ 1.4 0.7
execute if entity @s[tag=mobs.shot_spear] run particle minecraft:soul_fire_flame ~ ~ ~ 0.2 0.2 0.2 0.1 30
function mobs:wild/shot_hit
kill @s
