' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.game.skill
' juses StdUtil HashMap GameSkillType BasicArrayList BasicArrayListD StringMaker CommonSeps GameSkillPropertyInterface

Type GameSkill Extends JObject
    Field gameSkillType_GameSkill_t:GameSkillType
    Field extra_GameSkill:String
    Field time_GameSkill:Int
    Field vector_GameSkill:BasicArrayList
    Field GAME_SKILL_LABEL_GameSkill:String
    Field EXTRA_LABEL_GameSkill:String
    Field TIME_LABEL_GameSkill:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameSkill()
        Self.GAME_SKILL_LABEL_GameSkill = "GameSkill: "
        Self.EXTRA_LABEL_GameSkill = "Extra: "
        Self.TIME_LABEL_GameSkill = "Time: "
    End Method
    

    Method jinit_GameSkill:GameSkill(gameSkillType_l:GameSkillType, extra:String, time:Int)
        Self.jfields_GameSkill()
        Self.setGameSkillType(gameSkillType_l)
        Self.setExtra(extra)
        Self.setTime(time)
        Self.vector_GameSkill = New BasicArrayListD.jinit_BasicArrayListD()
        GameSkill_S.jc().hashMap_t.put(New StringMaker.jinit_StringMaker().append(Self.getGameSkillType().getName()).append(CommonSeps_S.getInstance().SPACE).append(extra).toString(), Self)
        Return Self
    End Method
    

    Method getGameSkillType:GameSkillType()
        Return Self.gameSkillType_GameSkill_t
    End Method
    

    Method setGameSkillType(gameSkillType_l:GameSkillType)
        Self.gameSkillType_GameSkill_t = gameSkillType_l
    End Method
    

    Method getExtra:String()
        Return Self.extra_GameSkill
    End Method
    

    Method setExtra(extra:String)
        Self.extra_GameSkill = extra
    End Method
    

    Method getTime:Int()
        Return Self.time_GameSkill
    End Method
    

    Method setTime(time:Int)
        Self.time_GameSkill = time
    End Method
    

    Method addProperty(gameSkillPropertyInterface_l:GameSkillPropertyInterface)
        Self.vector_GameSkill.add(gameSkillPropertyInterface_l)
    End Method
    

    Method getProperties:BasicArrayList()
        Return Self.vector_GameSkill
    End Method
    

    Method toString:String()
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.GAME_SKILL_LABEL_GameSkill)
        stringBuffer.append(Self.getGameSkillType().toString())
        stringBuffer.append(commonSeps_l.SPACE)
        stringBuffer.append(Self.EXTRA_LABEL_GameSkill)
        stringBuffer.append(Self.getExtra())
        stringBuffer.append(commonSeps_l.SPACE)
        stringBuffer.append(Self.TIME_LABEL_GameSkill)
        stringBuffer.appendlong(Long(Self.getTime()))
        Return stringBuffer.toString()
    End Method
End Type

Type GameSkill_S
    Global jinst:GameSkill_S
    Field hashMap_t:HashMap

    Function jc:GameSkill_S()
        If jinst = Null Then
            jinst = New GameSkill_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.hashMap_t = StdUtil_S.getInstance().createHashMap()
    End Method
    

    Function getInstance:GameSkill(gameSkillType_l:GameSkillType, extra:String)
        Return GameSkill(GameSkill_S.jc().hashMap_t.get(New StringMaker.jinit_StringMaker().append(gameSkillType_l.getName()).append(CommonSeps_S.getInstance().SPACE).append(extra).toString()))
    End Function
End Type

