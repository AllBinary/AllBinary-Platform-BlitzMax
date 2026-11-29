' Generated Code Do Not Modify
' package org.allbinary.game.layer.pickup
' juses PickupProcessorInterface Exception PickedUpLayerInterface

Interface PickupBehaviorInterface
    Method doPickup(pickupProcessorInterface_l:PickupProcessorInterface)
    Method doPickupLayer(pickupLayerInterface:PickedUpLayerInterface)
End Interface

Type PickupBehaviorInterface_S
    Global jinst:PickupBehaviorInterface_S

    Function jc:PickupBehaviorInterface_S()
        If jinst = Null Then
            jinst = New PickupBehaviorInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

