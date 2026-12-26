#> riol.assets:core/weapon/001.bow/skill/1/right_click/_
#
#
# @within
#   function riol.assets:trigger/right_click/_

### スキル1
    
    # 召喚
    execute anchored eyes run summon item_display ^ ^ ^ {Tags:["riol.cc.projectile","riol.cc.trigger.tick","riol.cc.001_Bow.skill1.proje","riol.cc.init"],item:{id:"minecraft:stick",components:{"minecraft:item_model":"riol.cc:000.debug_stick/skill_entity/idle","minecraft:custom_model_data":{floats:[0,0]}}},teleport_duration:1,item_display:"firstperson_lefthand",transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[3f,3f,3f]}}
    execute as @e[type=item_display,tag=riol.cc.init,limit=1] run function #oh_my_dat:please
    execute store result storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].ProjectileData.Owner int 1 run scoreboard players get @s OhMyDatID
    execute anchored eyes run tp @e[type=item_display,tag=riol.cc.init] ^ ^ ^ ~ ~
    scoreboard players set @e[type=item_display,tag=riol.cc.init] SkillTick -1
    tag @e[type=item_display,tag=riol.cc.init,limit=1] remove riol.cc.init

    #音
    function riol.assets:core/visual/sound/bow/skill1/shoot

    # CD
    function #oh_my_dat:please
    tag @s add inCooldown.skill1
    scoreboard players set @s Skill1CD 30
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill1Data.CD set value 30
    execute if predicate riol.assets:weapon/001.bow/player/mainhand/wind_bomb run item modify entity @s weapon.mainhand riol.assets:is_cooldown

    tag @s remove riol.cc.trigger.right_click