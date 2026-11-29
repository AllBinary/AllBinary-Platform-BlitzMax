' Generated Code Do Not Modify
' package org.allbinary.game.health
' juses

Interface HealthListenerInterface
    Method onHealthChange()
End Interface

Type HealthListenerInterface_S
    Global jinst:HealthListenerInterface_S

    Function jc:HealthListenerInterface_S()
        If jinst = Null Then
            jinst = New HealthListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

