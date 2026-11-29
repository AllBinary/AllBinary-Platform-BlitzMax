' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses Driver

Interface DriverCompositeInterface
    Method getDriver:Driver()
End Interface

Type DriverCompositeInterface_S
    Global jinst:DriverCompositeInterface_S

    Function jc:DriverCompositeInterface_S()
        If jinst = Null Then
            jinst = New DriverCompositeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

