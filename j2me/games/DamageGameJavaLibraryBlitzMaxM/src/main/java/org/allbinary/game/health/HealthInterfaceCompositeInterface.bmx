' Generated Code Do Not Modify
' package org.allbinary.game.health
' juses Health

Interface HealthInterfaceCompositeInterface
    Method getHealthInterface:Health()
End Interface

Type HealthInterfaceCompositeInterface_S
    Global jinst:HealthInterfaceCompositeInterface_S

    Function jc:HealthInterfaceCompositeInterface_S()
        If jinst = Null Then
            jinst = New HealthInterfaceCompositeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

