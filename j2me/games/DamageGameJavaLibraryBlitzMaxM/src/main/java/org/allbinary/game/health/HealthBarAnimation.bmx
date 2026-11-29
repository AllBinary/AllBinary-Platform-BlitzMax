' Generated Code Do Not Modify
' package org.allbinary.game.health
' juses Animation BasicColorFactory AllBinaryLayer BasicHudFactory Exception

Type HealthBarAnimation Extends Animation
    Field basicColorFactory_HealthBarAnimation_t:BasicColorFactory
    Field x2:Int
    Field thickness:Int
    Field location_HealthBarAnimation:Int
    Field allbinaryLayer_t:AllBinaryLayer

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HealthBarAnimation()
        Self.basicColorFactory_HealthBarAnimation_t = BasicColorFactory_S.getInstance()
    End Method
    

    Method jinit_HealthBarAnimation:HealthBarAnimation(layerInterface:AllBinaryLayer, location:Int)
        Self.jinit_Animation()
        Self.jfields_HealthBarAnimation()
        Self.allbinaryLayer_t = layerInterface
        Self.location_HealthBarAnimation = location
        Local basicHudFactory_l:BasicHudFactory = BasicHudFactory_S.getInstance()
        If (Self.location_HealthBarAnimation <> basicHudFactory_l.TOPLEFT) And (Self.location_HealthBarAnimation <> basicHudFactory_l.BOTTOMLEFT) Then
            Throw New Exception.jinit_Exception("Location Not Valid")
        End If
        If layerInterface.getWidth() > 40 Then
            Self.thickness = 3
        ElseIf layerInterface.getWidth() > 20 Then
            Self.thickness = 2
        Else
            Self.thickness = 1
        End If
        Return Self
    End Method
    

    Method onHealthChange(newX2:Int)
        Self.x2 = newX2
        Local quarter:Int = (Self.allbinaryLayer_t.getWidth() Sar 2)
        If Self.x2 > (quarter * 3) Then
            Self.basicColor_t = Self.basicColorFactory_HealthBarAnimation_t.GREEN
            Self.colorP = Self.basicColor_t.intValue()
        ElseIf Self.x2 > (quarter * 2) Then
            Self.basicColor_t = Self.basicColorFactory_HealthBarAnimation_t.YELLOW
            Self.colorP = Self.basicColor_t.intValue()
        ElseIf Self.x2 > quarter Then
            Self.basicColor_t = Self.basicColorFactory_HealthBarAnimation_t.ORANGE
            Self.colorP = Self.basicColor_t.intValue()
        Else
            Self.basicColor_t = Self.basicColorFactory_HealthBarAnimation_t.RED
            Self.colorP = Self.basicColor_t.intValue()
        End If
    End Method
    

    Method getY:Int()
        Local basicHudFactory_l:BasicHudFactory = BasicHudFactory_S.getInstance()
        If Self.location_HealthBarAnimation = basicHudFactory_l.TOPLEFT Then
            Return (Self.allbinaryLayer_t.getViewPosition().getY() - 4)
        ElseIf Self.location_HealthBarAnimation = basicHudFactory_l.BOTTOMLEFT Then
            Return (Self.allbinaryLayer_t.getViewPosition().getY2() + 4)
        End If
        Return -1
    End Method
End Type

Type HealthBarAnimation_S
    Global jinst:HealthBarAnimation_S

    Function jc:HealthBarAnimation_S()
        If jinst = Null Then
            jinst = New HealthBarAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

