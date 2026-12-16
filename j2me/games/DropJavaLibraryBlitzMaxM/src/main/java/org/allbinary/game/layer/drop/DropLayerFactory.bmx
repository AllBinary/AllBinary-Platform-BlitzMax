' Generated Code Do Not Modify
' package org.allbinary.game.layer.drop
' juses BasicArrayListD BasicArrayList BasicArrayListUtil PickedUpLayerInterfaceFactoryInterface

Type DropLayerFactory Extends JObject
    Field list_DropLayerFactory_t:BasicArrayList
    Field basicArrayListUtil_DropLayerFactory_t:BasicArrayListUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DropLayerFactory()
        Self.list_DropLayerFactory_t = New BasicArrayListD.jinit_BasicArrayListD()
        Self.basicArrayListUtil_DropLayerFactory_t = BasicArrayListUtil_S.getInstance()
    End Method
    

    Method jinit_DropLayerFactory:DropLayerFactory()
        Self.jfields_DropLayerFactory()
        Return Self
    End Method
    

    Method clear()
        Self.list_DropLayerFactory_t.clear()
    End Method
    

    Method getSize:Int()
        Return Self.list_DropLayerFactory_t.size()
    End Method
    

    Method getRandomInstance:PickedUpLayerInterfaceFactoryInterface()
        Return PickedUpLayerInterfaceFactoryInterface(Self.basicArrayListUtil_DropLayerFactory_t.getRandom(Self.list_DropLayerFactory_t))
    End Method
    

    Method add(layerInterfaceFactoryInterface:PickedUpLayerInterfaceFactoryInterface)
        Self.list_DropLayerFactory_t.add(layerInterfaceFactoryInterface)
    End Method
    

    Method getList:BasicArrayList()
        Return Self.list_DropLayerFactory_t
    End Method
End Type

Type DropLayerFactory_S
    Global jinst:DropLayerFactory_S
    Field DROP_LAYER_FACTORY:DropLayerFactory

    Function jc:DropLayerFactory_S()
        If jinst = Null Then
            jinst = New DropLayerFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.DROP_LAYER_FACTORY = New DropLayerFactory.jinit_DropLayerFactory()
    End Method
    

    Function getInstance:DropLayerFactory()
        Return DropLayerFactory_S.jc().DROP_LAYER_FACTORY
    End Function
End Type

