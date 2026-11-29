' Generated Code Do Not Modify
' package org.allbinary.game.layer.pickup
' juses AllBinaryLayer Exception

Interface PickupProcessorInterface
    Method process(sourceLayerInterface:AllBinaryLayer)
End Interface

Type PickupProcessorInterface_S
    Global jinst:PickupProcessorInterface_S

    Function jc:PickupProcessorInterface_S()
        If jinst = Null Then
            jinst = New PickupProcessorInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

