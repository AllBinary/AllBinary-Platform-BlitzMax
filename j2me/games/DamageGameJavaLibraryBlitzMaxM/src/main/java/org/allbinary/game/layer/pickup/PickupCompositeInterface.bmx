' Generated Code Do Not Modify
' package org.allbinary.game.layer.pickup
' juses PickupBehavior

Interface PickupCompositeInterface
    Method getPickupBehavior:PickupBehavior()
    Method setPickupBehavior(pickupBehavior_l:PickupBehavior)
End Interface

Type PickupCompositeInterface_S
    Global jinst:PickupCompositeInterface_S

    Function jc:PickupCompositeInterface_S()
        If jinst = Null Then
            jinst = New PickupCompositeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

