# As what walks
function phantom:internal/npc/load
data modify storage phantom:ctx npc.equipment set from storage mobs: look.worn
function phantom:internal/npc/save
function phantom:internal/npc/find_body
function phantom:internal/inventory/wear
