#> riol.assets:core/weapon/002.spear/skill/2/_
#
#
# @within
#   function riol.assets:trigger/right_click/_

### スキル1
    
    tag @s remove riol.cc.trigger.right_click
    execute if entity @s[tag=inSkill.ultimate] run return run function riol.assets:core/weapon/002.spear/skill/2/in_ultimate/_

    # CDを設定
    function #oh_my_dat:please
    tag @s add inCooldown.skill2
    scoreboard players set @s Skill2CD 200
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill2Data.CD set value 200

    # 投げる
    tag @s add riol.cc.summoner
    execute anchored eyes run summon armor_stand ^ ^ ^ {Invisible:1b,Invulnerable:1b,Tags:["riol.cc.init","riol.cc.trigger.tick","riol.cc.summon_entity","riol.cc.002_WaterSpear.skill2.summon_entity"]}
    execute anchored eyes positioned ^ ^ ^ run summon item_display ~ ~2 ~ \
    {Tags:["riol.cc.init",riol.cc.002_WaterSpear.skill2.display],item:{id:"minecraft:stick",components:{"minecraft:item_model":"riol.cc:002.water_spear/geyser/idle","custom_model_data":{floats:[0,0]}}},teleport_duration:1,item_display:firstperson_lefthand,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,-1f,0f],scale:[2f,2f,2f]}}
    ride @e[tag=riol.cc.init,type=item_display,limit=1] mount @e[tag=riol.cc.init,type=armor_stand,limit=1]
    execute as @e[tag=riol.cc.init,type=armor_stand] run function riol.assets:core/weapon/002.spear/skill/2/init
    tag @e[tag=riol.cc.init] remove riol.cc.init
    tag @s remove riol.cc.summoner


    playsound minecraft:entity.arrow.shoot master @a ~ ~ ~ 1 0.6 0
