' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.pickup.life
' juses AllBinaryLayer LifeVisitorInterface StringUtil Rectangle PointFactory ViewPosition Exception Graphics Life

Type LifeLayer Extends AllBinaryLayer Implements LifeVisitorInterface
    

    Method jinit_LifeLayer:LifeLayer()
        Self.jinit_AllBinaryLayer(StringUtil_S.getInstance().EMPTY_STRING, New Rectangle.jinit_Rectangle(PointFactory_S.getInstance().ZERO_ZERO, 0, 0), ViewPosition_S.getInstanceD())
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics)
    End Method
    

    Method visit(lifeInterface:Life)
        lifeInterface.add(JR.toShort(Int(1)))
    End Method
End Type

Type LifeLayer_S
    Global jinst:LifeLayer_S

    Function jc:LifeLayer_S()
        If jinst = Null Then
            jinst = New LifeLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

