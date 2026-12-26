#> riol.assets:core/weapon/002.spear/skill/2/geyser/delete
#
#
# @within
#   function riol.assets:core/weapon/002.spear/skill/2/geyser/duration/_

    execute on passengers run kill @s
    particle end_rod ~ ~ ~ 0 0 0 0.5 30 force
    playsound minecraft:block.fire.extinguish master @a ~ ~ ~ 2 1
    playsound minecraft:block.respawn_anchor.deplete master @a ~ ~ ~ 0.8 2
    kill @s