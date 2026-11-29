' Generated Code Do Not Modify
' package org.allbinary.game.health
' juses HealthInterface

Interface HealthVisitorInterface
    Method visit(healthInterface_l:HealthInterface)
End Interface

Type HealthVisitorInterface_S
    Global jinst:HealthVisitorInterface_S

    Function jc:HealthVisitorInterface_S()
        If jinst = Null Then
            jinst = New HealthVisitorInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

