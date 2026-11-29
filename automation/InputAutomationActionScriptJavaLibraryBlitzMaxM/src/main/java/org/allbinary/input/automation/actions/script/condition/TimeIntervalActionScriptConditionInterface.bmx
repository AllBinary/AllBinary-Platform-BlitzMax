' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition
' juses TimeDelayHelper

Interface TimeIntervalActionScriptConditionInterface
    Method getTimeDelayHelper:TimeDelayHelper()
    Method log()
End Interface

Type TimeIntervalActionScriptConditionInterface_S
    Global jinst:TimeIntervalActionScriptConditionInterface_S

    Function jc:TimeIntervalActionScriptConditionInterface_S()
        If jinst = Null Then
            jinst = New TimeIntervalActionScriptConditionInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

