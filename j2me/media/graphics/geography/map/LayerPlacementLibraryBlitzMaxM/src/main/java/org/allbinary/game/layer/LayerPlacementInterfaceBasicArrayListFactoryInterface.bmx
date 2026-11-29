' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses BasicArrayList

Interface LayerPlacementInterfaceBasicArrayListFactoryInterface
    Method getInstance:BasicArrayList()
    Method getOnDemandResources:Int[]()
End Interface

Type LayerPlacementInterfaceBasicArrayListFactoryInterface_S
    Global jinst:LayerPlacementInterfaceBasicArrayListFactoryInterface_S

    Function jc:LayerPlacementInterfaceBasicArrayListFactoryInterface_S()
        If jinst = Null Then
            jinst = New LayerPlacementInterfaceBasicArrayListFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

