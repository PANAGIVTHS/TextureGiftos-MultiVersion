# Macro. a to d: the wall on both sides. k and l: before and behind it, e and f above that, g to j beside that
$execute if block $(a) #mobs:open run return fail
$execute if block $(b) #mobs:open run return fail
$execute if block $(c) #mobs:open run return fail
$execute if block $(d) #mobs:open run return fail
$execute unless block $(k) #mobs:open run return fail
$execute unless block $(l) #mobs:open run return fail
# Not in a tunnel, where it would never end
$execute unless block $(e) #mobs:open unless block $(g) #mobs:open unless block $(h) #mobs:open run return fail
$execute unless block $(f) #mobs:open unless block $(i) #mobs:open unless block $(j) #mobs:open run return fail
return 1
