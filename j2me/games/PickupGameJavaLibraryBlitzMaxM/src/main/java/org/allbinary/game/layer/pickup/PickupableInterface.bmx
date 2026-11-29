' Generated Code Do Not Modify
' package org.allbinary.game.layer.pickup
' juses

Interface PickupableInterface
End Interface

Type PickupableInterface_S
    Global jinst:PickupableInterface_S

    Function jc:PickupableInterface_S()
        If jinst = Null Then
            jinst = New PickupableInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

