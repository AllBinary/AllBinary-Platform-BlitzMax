' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition
' juses

Interface AlwaysActionScriptConditionInterface
    Method setIsOn(isOn:Int)
    Method isIsOn:Int()
    Method log()
End Interface

Type AlwaysActionScriptConditionInterface_S
    Global jinst:AlwaysActionScriptConditionInterface_S

    Function jc:AlwaysActionScriptConditionInterface_S()
        If jinst = Null Then
            jinst = New AlwaysActionScriptConditionInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

