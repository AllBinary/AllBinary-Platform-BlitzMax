' Generated Code Do Not Modify
' package org.allbinary.game.graphics.hud
' juses PointFactory GPoint

Type HudGraphicsPosition Extends JObject
    Field anchor_HudGraphicsPosition:Int
    Field point_HudGraphicsPosition:GPoint

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HudGraphicsPosition()
        Self.point_HudGraphicsPosition = PointFactory_S.getInstance().ZERO_ZERO
    End Method
    

    Method jinit_HudGraphicsPosition:HudGraphicsPosition(point:GPoint, anchor:Int)
        Self.jfields_HudGraphicsPosition()
        Self.setAnchor(anchor)
        Self.setPoint(point)
        Return Self
    End Method
    

    Method getAnchor:Int()
        Return Self.anchor_HudGraphicsPosition
    End Method
    

    Method setAnchor(anchor:Int)
        Self.anchor_HudGraphicsPosition = anchor
    End Method
    

    Method getPoint:GPoint()
        Return Self.point_HudGraphicsPosition
    End Method
    

    Method setPoint(point:GPoint)
        Self.point_HudGraphicsPosition = point
    End Method
End Type

Type HudGraphicsPosition_S
    Global jinst:HudGraphicsPosition_S
    Field NULL_HUD_GRAPHICS_POSITION:HudGraphicsPosition

    Function jc:HudGraphicsPosition_S()
        If jinst = Null Then
            jinst = New HudGraphicsPosition_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_HUD_GRAPHICS_POSITION = New HudGraphicsPosition.jinit_HudGraphicsPosition(PointFactory_S.getInstance().ZERO_ZERO, 9)
    End Method
End Type

