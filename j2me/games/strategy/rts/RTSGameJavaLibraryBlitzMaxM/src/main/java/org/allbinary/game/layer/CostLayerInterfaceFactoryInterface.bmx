' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses LayerInterfaceFactoryInterface Exception

Interface CostLayerInterfaceFactoryInterface Extends LayerInterfaceFactoryInterface
    Method getCost:Int()
End Interface

Type CostLayerInterfaceFactoryInterface_S
    Global jinst:CostLayerInterfaceFactoryInterface_S

    Function jc:CostLayerInterfaceFactoryInterface_S()
        If jinst = Null Then
            jinst = New CostLayerInterfaceFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

