' Generated Code Do Not Modify
' package org.allbinary.game.layer.pickup
' juses PickedUpLayerInterfaceFactoryInterface LayerInterfaceFactoryInterface

Interface CountedPickedUpLayerInterfaceFactoryInterface Extends PickedUpLayerInterfaceFactoryInterface, LayerInterfaceFactoryInterface
    Method getId:Int()
    Method getTotal:Int()
End Interface

Type CountedPickedUpLayerInterfaceFactoryInterface_S
    Global jinst:CountedPickedUpLayerInterfaceFactoryInterface_S

    Function jc:CountedPickedUpLayerInterfaceFactoryInterface_S()
        If jinst = Null Then
            jinst = New CountedPickedUpLayerInterfaceFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

