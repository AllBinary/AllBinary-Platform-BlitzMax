' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.pickup.points
' juses AllBinaryLayerCircularPool AllBinaryLayerFactoryInterface Exception PointsLayer ScoreableInterface AllBinaryLayer

Type PointsLayerCircularStaticPool Extends AllBinaryLayerCircularPool
    

    Method jinit_PointsLayerCircularStaticPool:PointsLayerCircularStaticPool(allbinaryLayerFactoryInterface_l:AllBinaryLayerFactoryInterface, total:Int)
        Self.jinit_AllBinaryLayerCircularPool()
        Super.initAllBinaryLayerCircularPool(allbinaryLayerFactoryInterface_l, total)
        Return Self
    End Method
    

    Method visit(sourceLayerInterface:AllBinaryLayer)
        Local pointsLayer_l:PointsLayer = PointsLayer(Self.getNextInstance())
        Local scoreableInterface_l:ScoreableInterface = ScoreableInterface(sourceLayerInterface)
        pointsLayer_l.visit(scoreableInterface_l)
    End Method
End Type

Type PointsLayerCircularStaticPool_S
    Global jinst:PointsLayerCircularStaticPool_S

    Function jc:PointsLayerCircularStaticPool_S()
        If jinst = Null Then
            jinst = New PointsLayerCircularStaticPool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

