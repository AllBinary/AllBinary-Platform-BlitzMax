' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.game.skill
' juses

Type GameSkillType Extends JObject
    Field SPELL_GAME_SKILL_TYPE_GameSkillType:String
    Field name_GameSkillType:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameSkillType()
        Self.SPELL_GAME_SKILL_TYPE_GameSkillType = "SpellGameSkillType: "
    End Method
    

    Method jinit_GameSkillType:GameSkillType(name:String)
        Self.jfields_GameSkillType()
        Self.setName(name)
        Return Self
    End Method
    

    Method getName:String()
        Return Self.name_GameSkillType
    End Method
    

    Method setName(name:String)
        Self.name_GameSkillType = name
    End Method
    

    Method toString:String()
        Return (Self.SPELL_GAME_SKILL_TYPE_GameSkillType + Self.getName())
    End Method
End Type

Type GameSkillType_S
    Global jinst:GameSkillType_S
    Field MANA:GameSkillType
    Field REPLENISH:GameSkillType
    Field TIMED:GameSkillType
    Field ATTACK:GameSkillType
    Field TRANSPORT:GameSkillType

    Function jc:GameSkillType_S()
        If jinst = Null Then
            jinst = New GameSkillType_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.MANA = New GameSkillType.jinit_GameSkillType("Mana")
        Self.REPLENISH = New GameSkillType.jinit_GameSkillType("Replenish")
        Self.TIMED = New GameSkillType.jinit_GameSkillType("Timed")
        Self.ATTACK = New GameSkillType.jinit_GameSkillType("Attack")
        Self.TRANSPORT = New GameSkillType.jinit_GameSkillType("Transport")
    End Method
End Type

