' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack.drop
' juses BasicArrayListD BasicArrayList BasicArrayListUtil LayerInterfaceFactoryInterface

Type RaceTrackAdjacentDropLayerFactory Extends JObject
    Field list_RaceTrackAdjacentDropLayerFactory_t:BasicArrayList
    Field basicArrayListUtil_RaceTrackAdjacentDropLayerFactory_t:BasicArrayListUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RaceTrackAdjacentDropLayerFactory()
        Self.list_RaceTrackAdjacentDropLayerFactory_t = New BasicArrayListD.jinit_BasicArrayListD()
        Self.basicArrayListUtil_RaceTrackAdjacentDropLayerFactory_t = BasicArrayListUtil_S.getInstance()
    End Method
    

    Method jinit_RaceTrackAdjacentDropLayerFactory:RaceTrackAdjacentDropLayerFactory()
        Self.jfields_RaceTrackAdjacentDropLayerFactory()
        Return Self
    End Method
    

    Method clear()
        Self.list_RaceTrackAdjacentDropLayerFactory_t.clear()
    End Method
    

    Method getSize:Int()
        Return Self.list_RaceTrackAdjacentDropLayerFactory_t.size()
    End Method
    

    Method getRandomInstance:LayerInterfaceFactoryInterface()
        Return LayerInterfaceFactoryInterface(Self.basicArrayListUtil_RaceTrackAdjacentDropLayerFactory_t.getRandom(Self.list_RaceTrackAdjacentDropLayerFactory_t))
    End Method
    

    Method add(layerInterfaceFactoryInterface_l:LayerInterfaceFactoryInterface)
        Self.list_RaceTrackAdjacentDropLayerFactory_t.add(layerInterfaceFactoryInterface_l)
    End Method
End Type

Type RaceTrackAdjacentDropLayerFactory_S
    Global jinst:RaceTrackAdjacentDropLayerFactory_S
    Field DROP_LAYER_FACTORY:RaceTrackAdjacentDropLayerFactory

    Function jc:RaceTrackAdjacentDropLayerFactory_S()
        If jinst = Null Then
            jinst = New RaceTrackAdjacentDropLayerFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.DROP_LAYER_FACTORY = New RaceTrackAdjacentDropLayerFactory.jinit_RaceTrackAdjacentDropLayerFactory()
    End Method
    

    Function getInstance:RaceTrackAdjacentDropLayerFactory()
        Return RaceTrackAdjacentDropLayerFactory_S.jc().DROP_LAYER_FACTORY
    End Function
End Type

