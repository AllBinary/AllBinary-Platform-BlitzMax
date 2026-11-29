' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses LayerPlacementInterfaceBasicArrayListFactoryInterface

Interface GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory
    Method getInstance:LayerPlacementInterfaceBasicArrayListFactoryInterface(level:Int)
    Method size:Int()
End Interface

Type GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory_S
    Global jinst:GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory_S

    Function jc:GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory_S()
        If jinst = Null Then
            jinst = New GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

