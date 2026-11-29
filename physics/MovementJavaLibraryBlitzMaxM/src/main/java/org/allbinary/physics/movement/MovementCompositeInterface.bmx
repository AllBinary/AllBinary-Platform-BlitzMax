' Generated Code Do Not Modify
' package org.allbinary.physics.movement
' juses Movement

Interface MovementCompositeInterface
    Method getMovement:Movement()
End Interface

Type MovementCompositeInterface_S
    Global jinst:MovementCompositeInterface_S

    Function jc:MovementCompositeInterface_S()
        If jinst = Null Then
            jinst = New MovementCompositeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

