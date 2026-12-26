#> riol.cc:core/death/_
#
#
#
#

### 死亡処理をします。

    # ゲームルールを変更
    execute if entity @s[type=player] run gamerule show_death_messages false

    # デスメッセージを表示
    execute if entity @s[type=player] unless score @s DeathTrigger matches 1.. if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData{noOwner:1b} if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData{damageName:"None"} run function riol.cc:core/death/message/no_attacker/none
    execute if entity @s[type=player] unless score @s DeathTrigger matches 1.. if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData.attackerID if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData{damageName:"None"} run function riol.cc:core/death/message/need_attacker/none with storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData
    execute if entity @s[type=player] unless score @s DeathTrigger matches 1.. if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData.attackerID if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData{damageName:"000.Debug.Stick_NormalAttack"} run function riol.cc:core/death/message/need_attacker/normal_attack with storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData
    execute if entity @s[type=player] unless score @s DeathTrigger matches 1.. if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData.attackerID if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData{damageName:"000.Debug.Stick_SkillAttack"} run function riol.cc:core/death/message/need_attacker/skill with storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData
    execute if entity @s[type=player] unless score @s DeathTrigger matches 1.. if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData.attackerID if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData{damageName:"001.Bow.Ultimate"} run function riol.cc:core/death/message/need_attacker/wind/whirlwind with storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData
    execute if entity @s[type=player] unless score @s DeathTrigger matches 1.. if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData.attackerID if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData{damageName:"002.Spear.JumpAttack"} run function riol.cc:core/death/message/need_attacker/spear/jump_attack with storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData
    execute if entity @s[type=player] unless score @s DeathTrigger matches 1.. if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData.attackerID if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData{damageName:"NormalAttack"} run function riol.cc:core/death/message/need_attacker/normal_attack with storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData
    execute if entity @s[type=player] unless score @s DeathTrigger matches 1.. if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData.attackerID if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData{damageName:"WeaponSkill"} run function riol.cc:core/death/message/need_attacker/weaponskill with storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData
    execute if entity @s[type=player] unless score @s DeathTrigger matches 1.. if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData.attackerID if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData{damageName:"Skill"} run function riol.cc:core/death/message/need_attacker/skill with storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData
    execute if entity @s[type=player] unless score @s DeathTrigger matches 1.. if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData.attackerID if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData{damageName:"Ultimate"} run function riol.cc:core/death/message/need_attacker/ultimate with storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData
    
    # キル/デスログを表示
    execute unless score @s DeathTrigger matches 1.. if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData.attackerID run function riol.cc:core/death/trigger/_ with storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData
    execute if score @s DeathTrigger matches 1.. if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].Log.damageData.attackerID run function riol.cc:core/death/trigger/vanilla with storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].Log.damageData
    execute if score @s DeathTrigger matches 1.. if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].Log.damageData.attackerID run tellraw @s[type=player] [{text:">> ",color:red},"死んでしまった。 -1"]
    execute if score @s DeathTrigger matches 1.. unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].Log.damageData.attackerID run tellraw @s[type=player] [{text:">> ",color:red},"死んでしまった。 -2"]

    # キル
    execute if entity @s[type=player] if score @s DeathTrigger matches 1.. unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].Log.damageData.attackerID run scoreboard players remove @s KDScore 1
    execute unless score @s DeathTrigger matches 1.. run kill @s
    execute if entity @s[type=player] run scoreboard players reset @s DeathTrigger
    
    # ステータスを戻す&ポイントを減算(デスペナ)
    execute if entity @s[type=player] run function riol.cc:core/death/init/_
    
    # ゲームルールを戻したりいろいろ事後処理
    gamerule show_death_messages true
    tag @s remove Death
    execute if entity @s[type=player] run data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].DamageAPI.deathData
    execute if entity @s[type=player] run data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].Log.damageData.attackerID
