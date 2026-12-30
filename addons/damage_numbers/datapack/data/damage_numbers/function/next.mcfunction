$execute unless score $(id) damage_numbers.alive = #now damage_numbers run function damage_numbers:gone {id:"$(id)"}
data remove storage damage_numbers: todo[-1]
execute if data storage damage_numbers: todo[-1].id run function damage_numbers:next with storage damage_numbers: todo[-1]
