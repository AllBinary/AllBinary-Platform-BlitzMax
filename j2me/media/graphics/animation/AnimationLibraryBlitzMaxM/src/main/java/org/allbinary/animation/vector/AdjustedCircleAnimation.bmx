' Generated Code Do Not Modify
' package org.allbinary.animation.vector
' juses CircleAnimation BasicColor AndroidUtil Graphics

Type AdjustedCircleAnimation Extends CircleAnimation
    Field xAdjustment_AdjustedCircleAnimation:Int
    Field yAdjustment_AdjustedCircleAnimation:Int
    

    Method jinit_AdjustedCircleAnimation:AdjustedCircleAnimation(width:Int, height:Int, basicColor_l:BasicColor)
        Self.jinit_CircleAnimation(width, height, basicColor_l)
        Return Self
    End Method
    

    Method initXY(xAdjustment:Int, yAdjustment:Int)
        Self.xAdjustment_AdjustedCircleAnimation = xAdjustment
        Self.yAdjustment_AdjustedCircleAnimation = yAdjustment
    End Method
    

    Method init(innerWidth:Int)
        If AndroidUtil_S.isAndroid() Then
            Local widthPortion:Int = (((innerWidth / 3) * 10) / 7)
            Self.xAdjustment_AdjustedCircleAnimation = -((Self.width Sar 1) - widthPortion)
            Self.yAdjustment_AdjustedCircleAnimation = Self.xAdjustment_AdjustedCircleAnimation
        Else
            Self.xAdjustment_AdjustedCircleAnimation = -((Self.width Sar 1) - innerWidth)
            Self.yAdjustment_AdjustedCircleAnimation = Self.xAdjustment_AdjustedCircleAnimation
        End If
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Local jhaN68531:BasicColor = Self.getBasicColorP(); Self.basicSetColorUtil.setBasicColorP3(graphics_l, jhaN68531, Self.getColor())
        graphics_l.drawArc(x + Self.xAdjustment_AdjustedCircleAnimation, y + Self.yAdjustment_AdjustedCircleAnimation, Self.width, Self.height, 0, Self.TOTAL_ANGLE)
    End Method
End Type

Type AdjustedCircleAnimation_S
    Global jinst:AdjustedCircleAnimation_S

    Function jc:AdjustedCircleAnimation_S()
        If jinst = Null Then
            jinst = New AdjustedCircleAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createAnimation:AdjustedCircleAnimation(width:Int, height:Int, xAdjustment:Int, yAdjustment:Int, basicColor_l:BasicColor)
        Local adjustedCircleAnimation_l:AdjustedCircleAnimation = New AdjustedCircleAnimation.jinit_AdjustedCircleAnimation(width, height, basicColor_l)
        adjustedCircleAnimation_l.initXY(xAdjustment, yAdjustment)
        Return adjustedCircleAnimation_l
    End Function
    

    Function createW:AdjustedCircleAnimation(width:Int, height:Int, innerWidth:Int, basicColor_l:BasicColor)
        Local adjustedCircleAnimation_l:AdjustedCircleAnimation = New AdjustedCircleAnimation.jinit_AdjustedCircleAnimation(width, height, basicColor_l)
        adjustedCircleAnimation_l.init(innerWidth)
        Return adjustedCircleAnimation_l
    End Function
End Type

