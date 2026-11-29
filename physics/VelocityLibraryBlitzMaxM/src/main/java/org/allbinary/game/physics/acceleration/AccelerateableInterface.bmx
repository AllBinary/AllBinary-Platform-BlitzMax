' Generated Code Do Not Modify
' package org.allbinary.game.physics.acceleration
' juses BasicDecimal

Interface AccelerateableInterface
    Method accelerate(accelerate:BasicDecimal)
End Interface

Type AccelerateableInterface_S
    Global jinst:AccelerateableInterface_S

    Function jc:AccelerateableInterface_S()
        If jinst = Null Then
            jinst = New AccelerateableInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

