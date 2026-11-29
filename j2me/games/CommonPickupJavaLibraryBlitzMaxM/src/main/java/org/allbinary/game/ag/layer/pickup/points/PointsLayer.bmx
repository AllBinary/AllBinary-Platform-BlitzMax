' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.pickup.points
' juses AllBinaryLayer StringUtil Rectangle PointFactory ViewPosition Exception Graphics ScoreableInterface

Type PointsLayer Extends AllBinaryLayer
    Field points_PointsLayer:Int
    

    Method jinit_PointsLayer:PointsLayer(points:Int)
        Self.jinit_AllBinaryLayer(StringUtil_S.getInstance().EMPTY_STRING, New Rectangle.jinit_Rectangle(PointFactory_S.getInstance().ZERO_ZERO, 0, 0), ViewPosition_S.getInstanceD())
        Self.points_PointsLayer = points
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics)
    End Method
    

    Method visit(scoreableInterface_l:ScoreableInterface)
        scoreableInterface_l.addPoints(Self.points_PointsLayer)
    End Method
End Type

Type PointsLayer_S
    Global jinst:PointsLayer_S

    Function jc:PointsLayer_S()
        If jinst = Null Then
            jinst = New PointsLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

