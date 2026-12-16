' Generated Code Do Not Modify
' package org.allbinary.game.layer.drop
' juses BasicArrayListD BasicArrayList BasicArrayListUtil AllBinaryLayerFactoryInterface

Type PlacedLayerFactory Extends JObject
    Field list_PlacedLayerFactory_t:BasicArrayList
    Field basicArrayListUtil_PlacedLayerFactory_t:BasicArrayListUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PlacedLayerFactory()
        Self.list_PlacedLayerFactory_t = New BasicArrayListD.jinit_BasicArrayListD()
        Self.basicArrayListUtil_PlacedLayerFactory_t = BasicArrayListUtil_S.getInstance()
    End Method
    

    Method jinit_PlacedLayerFactory:PlacedLayerFactory()
        Self.jfields_PlacedLayerFactory()
        Return Self
    End Method
    

    Method clear()
        Self.list_PlacedLayerFactory_t.clear()
    End Method
    

    Method getSize:Int()
        Return Self.list_PlacedLayerFactory_t.size()
    End Method
    

    Method getRandomInstance:AllBinaryLayerFactoryInterface()
        Return AllBinaryLayerFactoryInterface(Self.basicArrayListUtil_PlacedLayerFactory_t.getRandom(Self.list_PlacedLayerFactory_t))
    End Method
    

    Method add(layerInterfaceFactoryInterface:AllBinaryLayerFactoryInterface)
        Self.list_PlacedLayerFactory_t.add(layerInterfaceFactoryInterface)
    End Method
End Type

Type PlacedLayerFactory_S
    Global jinst:PlacedLayerFactory_S
    Field instance:PlacedLayerFactory

    Function jc:PlacedLayerFactory_S()
        If jinst = Null Then
            jinst = New PlacedLayerFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PlacedLayerFactory.jinit_PlacedLayerFactory()
    End Method
    

    Function getInstance:PlacedLayerFactory()
        Return PlacedLayerFactory_S.jc().instance
    End Function
End Type

