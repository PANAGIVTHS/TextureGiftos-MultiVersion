bossbar remove mobs:rider
playsound minecraft:ui.toast.challenge_complete hostile @a ~ ~ ~ 1 0.7
# His horse is free now, and lets you ride it
summon skeleton_horse ~ ~ ~ {Tame:1b,PersistenceRequired:1b,equipment:{saddle:{id:"minecraft:saddle",count:1}}}
