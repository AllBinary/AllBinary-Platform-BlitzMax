' Generated Code Do Not Modify
' package org.allbinary.game.layer.pickup
' juses AllBinaryLayer NullAnimationFactory Animation StringUtil Rectangle PointFactory ViewPosition Graphics

Type IconLayer Extends AllBinaryLayer
    Field animationInterface_IconLayer:Animation
    

    Method jinit_IconLayer:IconLayer(animationInterface:Animation, width:Int, height:Int)
        Self.jinit_AllBinaryLayer(StringUtil_S.getInstance().EMPTY_STRING, New Rectangle.jinit_Rectangle(PointFactory_S.getInstance().ZERO_ZERO, width, height), ViewPosition_S.getInstanceD())
        Self.animationInterface_IconLayer = animationInterface
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.animationInterface_IconLayer.paintXY(graphics_l, Self.x, Self.y)
    End Method
    

    Method paintThreed(graphics_l:Graphics)
        Self.animationInterface_IconLayer.paintThreedXYZ(graphics_l, Self.x, Self.y, Self.z)
    End Method
    

    Method getAnimationInterface:Animation()
        Return Self.animationInterface_IconLayer
    End Method
End Type

Type IconLayer_S
    Global jinst:IconLayer_S
    Field NULL_ICON_LAYER:IconLayer

    Function jc:IconLayer_S()
        If jinst = Null Then
            jinst = New IconLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_ICON_LAYER = New IconLayer.jinit_IconLayer(NullAnimationFactory_S.getFactoryInstance().getInstance(0), 0, 0)
    End Method
End Type

