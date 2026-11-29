' Generated Code Do Not Modify
' package org.allbinary.game
' juses TimeDelayHelper IntermissionEnableListenerInterface

Interface IntermissionInterface
    Method getTimeDelayHelper:TimeDelayHelper()
    Method isEnabled:Int()
    Method setEnabled(value:Int)
    Method setListener(enableListener:IntermissionEnableListenerInterface)
End Interface

Type IntermissionInterface_S
    Global jinst:IntermissionInterface_S

    Function jc:IntermissionInterface_S()
        If jinst = Null Then
            jinst = New IntermissionInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

