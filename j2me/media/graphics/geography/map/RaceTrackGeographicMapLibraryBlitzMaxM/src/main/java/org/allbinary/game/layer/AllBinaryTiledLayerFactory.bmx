' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses AllBinaryTiledLayerFactoryInterface AllBinaryTiledLayer TiledLayerFactory TiledLayer AllBinaryJ2METiledLayer BasicColorFactory RaceTrackInfo RaceTrackData Exception SmallIntegerSingletonFactory

Type AllBinaryTiledLayerFactory Extends JObject Implements AllBinaryTiledLayerFactoryInterface

    Method jinit_AllBinaryTiledLayerFactory:AllBinaryTiledLayerFactory()
        Return Self
    End Method
    

    Method getInstance:AllBinaryTiledLayer(raceTrackInfo_l:RaceTrackInfo, raceTrackData_l:RaceTrackData)
        Local allbinaryTiledLayer_l:AllBinaryTiledLayer
        Local tiledLayer_l:TiledLayer = New TiledLayerFactory.jinit_TiledLayerFactory().getInstance(raceTrackData_l)
        Local jhaN69172:JInteger = raceTrackData_l.getId(); Local jhaN69196:Int[][] = raceTrackData_l.getMapArray(); allbinaryTiledLayer_l = New AllBinaryJ2METiledLayer.jinit_AllBinaryJ2METiledLayer(jhaN69172, tiledLayer_l, jhaN69196, BasicColorFactory_S.getInstance().RED.intValue())
        allbinaryTiledLayer_l.setCells(raceTrackData_l.getMapArray())
        Return allbinaryTiledLayer_l
    End Method
    

    Method getMiniInstance:AllBinaryTiledLayer(raceTrackData_l:RaceTrackData)
        Local smallIntegerSingletonFactory_l:SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_S.getInstance()
        Local tiledLayer_l:TiledLayer = New TiledLayerFactory.jinit_TiledLayerFactory().getMiniInstance(raceTrackData_l)
        Local jhaN69548:JInteger = smallIntegerSingletonFactory_l.getAt((raceTrackData_l.getId().intValue() + 100) + 1); Local jhaN69617:Int[][] = raceTrackData_l.getMapArray(); Local allbinaryTiledLayer_l:AllBinaryTiledLayer = New AllBinaryJ2METiledLayer.jinit_AllBinaryJ2METiledLayer(jhaN69548, tiledLayer_l, jhaN69617, BasicColorFactory_S.getInstance().RED.intValue())
        allbinaryTiledLayer_l.setCells(raceTrackData_l.getMapArray())
        Return allbinaryTiledLayer_l
    End Method
End Type

Type AllBinaryTiledLayerFactory_S
    Global jinst:AllBinaryTiledLayerFactory_S

    Function jc:AllBinaryTiledLayerFactory_S()
        If jinst = Null Then
            jinst = New AllBinaryTiledLayerFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

