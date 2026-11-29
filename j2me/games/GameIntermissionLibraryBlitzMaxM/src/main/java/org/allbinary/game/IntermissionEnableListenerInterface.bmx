' Generated Code Do Not Modify
' package org.allbinary.game
' juses

Interface IntermissionEnableListenerInterface
    Method notifyIntermission(enable:Int)
End Interface

Type IntermissionEnableListenerInterface_S
    Global jinst:IntermissionEnableListenerInterface_S

    Function jc:IntermissionEnableListenerInterface_S()
        If jinst = Null Then
            jinst = New IntermissionEnableListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

