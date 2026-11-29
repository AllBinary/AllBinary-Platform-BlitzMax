' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.pickup.points
' juses AllBinaryLayerFactoryInterface PointsLayer AllBinaryLayer Exception

Type PointsLayerFactory Extends JObject Implements AllBinaryLayerFactoryInterface
    Field points_PointsLayerFactory:Int
    

    Method jinit_PointsLayerFactory:PointsLayerFactory(points:Int)
        Self.points_PointsLayerFactory = points
        Return Self
    End Method
    

    Method getInstance:AllBinaryLayer()
        Return New PointsLayer.jinit_PointsLayer(Self.points_PointsLayerFactory)
    End Method
End Type

Type PointsLayerFactory_S
    Global jinst:PointsLayerFactory_S

    Function jc:PointsLayerFactory_S()
        If jinst = Null Then
            jinst = New PointsLayerFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

