#> riol.assets:core/weapon/002.spear/skill/2/geyser/in
#
#
# @within
#   function riol.assets:core/weapon/002.spear/skill/2/**

    tag @s add riol.cc.002_WaterSpear.skill2.summon_entity.ult
    scoreboard players operation @s AttackSpeed += $WaterSpear.skill2.ultimate.speed _Database
    scoreboard players operation @s SkillTick += $WaterSpear.skill2.ultimate.duration _Database
    scoreboard players remove @a[tag=riol.cc.owner] Skill2CD 40