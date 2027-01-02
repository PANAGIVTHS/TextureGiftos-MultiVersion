# As a mob, at it: eats one thing that lies there, and gets better. Macro: {what}
$function mobs:more/take_it {what:"$(what)",much:"one"}
execute if entity @s[tag=mobs.got_it] run function mobs:more/heal {by:60,to:100}
