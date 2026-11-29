' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses CostLayerInterfaceFactoryInterface

Interface DemoLockedWithCostLayerInterfaceFactoryInterface Extends CostLayerInterfaceFactoryInterface
    Method isDemoLocked:Int()
End Interface

Type DemoLockedWithCostLayerInterfaceFactoryInterface_S
    Global jinst:DemoLockedWithCostLayerInterfaceFactoryInterface_S

    Function jc:DemoLockedWithCostLayerInterfaceFactoryInterface_S()
        If jinst = Null Then
            jinst = New DemoLockedWithCostLayerInterfaceFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

