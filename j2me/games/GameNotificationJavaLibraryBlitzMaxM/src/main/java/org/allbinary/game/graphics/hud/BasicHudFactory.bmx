' Generated Code Do Not Modify
' package org.allbinary.game.graphics.hud
' juses

Type BasicHudFactory Extends JObject
    Field DIRECTION_EXCEPTION:String
    Field VERTICAL:Int
    Field HORIZONTAL:Int
    Field BOTTOMLEFT:Int
    Field BOTTOMRIGHT:Int
    Field TOPLEFT:Int
    Field TOPRIGHT:Int
    Field BOTTOMCENTER:Int
    Field TOPCENTER:Int
    Field ABSOLUTE:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicHudFactory()
        Self.DIRECTION_EXCEPTION = "Only Horizontal Direction is Allowed Currently"
        Self.VERTICAL = 0
        Self.HORIZONTAL = 1
        Self.BOTTOMLEFT = 0
        Self.BOTTOMRIGHT = 1
        Self.TOPLEFT = 2
        Self.TOPRIGHT = 3
        Self.BOTTOMCENTER = 4
        Self.TOPCENTER = 5
        Self.ABSOLUTE = 6
    End Method
    

    Method jinit_BasicHudFactory:BasicHudFactory()
        Self.jfields_BasicHudFactory()
        Return Self
    End Method
End Type

Type BasicHudFactory_S
    Global jinst:BasicHudFactory_S
    Field instance:BasicHudFactory

    Function jc:BasicHudFactory_S()
        If jinst = Null Then
            jinst = New BasicHudFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BasicHudFactory.jinit_BasicHudFactory()
    End Method
    

    Function getInstance:BasicHudFactory()
        Return BasicHudFactory_S.jc().instance
    End Function
End Type

