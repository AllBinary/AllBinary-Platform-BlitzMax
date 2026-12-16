' Generated Code Do Not Modify
' package org.allbinary.game.layer.pickup
' juses BasicArrayList BasicArrayListD

Type CountedPickedUpLayerInterfaceFactoryPool Extends JObject
    Field list_CountedPickedUpLayerInterfaceFactoryPool_t:BasicArrayList
    

    Method jinit_CountedPickedUpLayerInterfaceFactoryPool:CountedPickedUpLayerInterfaceFactoryPool()
        Self.list_CountedPickedUpLayerInterfaceFactoryPool_t = New BasicArrayListD.jinit_BasicArrayListD()
        Return Self
    End Method
    

    Method getList:BasicArrayList()
        Return Self.list_CountedPickedUpLayerInterfaceFactoryPool_t
    End Method
End Type

Type CountedPickedUpLayerInterfaceFactoryPool_S
    Global jinst:CountedPickedUpLayerInterfaceFactoryPool_S
    Field SINGLETON:CountedPickedUpLayerInterfaceFactoryPool

    Function jc:CountedPickedUpLayerInterfaceFactoryPool_S()
        If jinst = Null Then
            jinst = New CountedPickedUpLayerInterfaceFactoryPool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New CountedPickedUpLayerInterfaceFactoryPool.jinit_CountedPickedUpLayerInterfaceFactoryPool()
    End Method
    

    Function getInstance:CountedPickedUpLayerInterfaceFactoryPool()
        Return CountedPickedUpLayerInterfaceFactoryPool_S.jc().SINGLETON
    End Function
    

    Function init()
        CountedPickedUpLayerInterfaceFactoryPool_S.jc().SINGLETON = New CountedPickedUpLayerInterfaceFactoryPool.jinit_CountedPickedUpLayerInterfaceFactoryPool()
    End Function
End Type

