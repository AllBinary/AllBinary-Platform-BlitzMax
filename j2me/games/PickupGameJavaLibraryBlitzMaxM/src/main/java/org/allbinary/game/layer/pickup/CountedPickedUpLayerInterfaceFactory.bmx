' Generated Code Do Not Modify
' package org.allbinary.game.layer.pickup
' juses PickedUpLayerInterfaceFactory CountedPickedUpLayerInterfaceFactoryInterface PickedUpLayerTypeFactory IconLayer NullAnimationFactory CountedPickedUpLayerInterfaceFactoryPool BasicArrayList PickedUpLayerType Animation Exception CommonStrings AllBinaryLayer ABHashtable

Type CountedPickedUpLayerInterfaceFactory Extends PickedUpLayerInterfaceFactory Implements CountedPickedUpLayerInterfaceFactoryInterface
    Field id_CountedPickedUpLayerInterfaceFactory:Int
    

    Method jinit_CountedPickedUpLayerInterfaceFactory:CountedPickedUpLayerInterfaceFactory(pickeUpLayerType:PickedUpLayerType, iconLayer_l:IconLayer, animationInterface:Animation)
        Self.jinit_PickedUpLayerInterfaceFactory(pickeUpLayerType, iconLayer_l, animationInterface)
        Local list:BasicArrayList = CountedPickedUpLayerInterfaceFactoryPool_S.getInstance().getList()
        Self.id_CountedPickedUpLayerInterfaceFactory = list.size()
        list.add(Self)
        Return Self
    End Method
    

    Method getNextInstance:AllBinaryLayer(hashtable:ABHashtable, x:Int, y:Int, z:Int)
        Throw New Exception.jinit_Exception(CommonStrings_S.getInstance().NOT_IMPLEMENTED)
    End Method
    

    Method getTotal:Int()
        Return -1
    End Method
    

    Method getId:Int()
        Return Self.id_CountedPickedUpLayerInterfaceFactory
    End Method
End Type

Type CountedPickedUpLayerInterfaceFactory_S
    Global jinst:CountedPickedUpLayerInterfaceFactory_S
    Field NULL_COUNTED_PICKUP_LAYER_FACTORY:CountedPickedUpLayerInterfaceFactory

    Function jc:CountedPickedUpLayerInterfaceFactory_S()
        If jinst = Null Then
            jinst = New CountedPickedUpLayerInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_COUNTED_PICKUP_LAYER_FACTORY = New CountedPickedUpLayerInterfaceFactory.jinit_CountedPickedUpLayerInterfaceFactory(PickedUpLayerTypeFactory_S.getInstance().NONE, IconLayer_S.jc().NULL_ICON_LAYER, NullAnimationFactory_S.getFactoryInstance().getInstance(0))
    End Method
End Type

