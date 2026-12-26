#> riol.assets:core/weapon/002.spear/skill/2/geyser/start
#
#
# @within
#   function riol.assets:core/weapon/002.spear/skill/2/geyser/tick

    playsound minecraft:block.respawn_anchor.charge master @a ~ ~ ~ 0.5 2
    data modify entity @s Motion set value [0.0f,0.0f,0.0f]
    execute on passengers run kill @s
    data modify entity @s Marker set value true
    execute anchored eyes run summon item_display ~ ~ ~ \
    {Tags:["riol.cc.init","riol.cc.002_WaterSpear.skill2.display"],item:{id:"minecraft:stick",components:{"minecraft:item_model":"riol.cc:002.water_spear/geyser/idle","custom_model_data":{floats:[0,0]}}},teleport_duration:1,item_display:firstperson_lefthand,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,1f,0f],scale:[2f,2f,2f]}}
    ride @e[tag=riol.cc.init,type=item_display,limit=1] mount @s
    tag @e[tag=riol.cc.init] remove riol.cc.init