' Generated Code Do Not Modify
' package org.allbinary.game.layer.drop
' juses LayerInterface PickedUpLayerInterface Exception

Interface DropLayerInterface Extends LayerInterface
    Method getDroppedLayer:PickedUpLayerInterface()
End Interface

Type DropLayerInterface_S
    Global jinst:DropLayerInterface_S

    Function jc:DropLayerInterface_S()
        If jinst = Null Then
            jinst = New DropLayerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

