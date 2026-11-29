' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.game.skill
' juses

Interface GameSkillPropertyInterface
    Method getName:String()
    Method getValue:String()
End Interface

Type GameSkillPropertyInterface_S
    Global jinst:GameSkillPropertyInterface_S

    Function jc:GameSkillPropertyInterface_S()
        If jinst = Null Then
            jinst = New GameSkillPropertyInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

