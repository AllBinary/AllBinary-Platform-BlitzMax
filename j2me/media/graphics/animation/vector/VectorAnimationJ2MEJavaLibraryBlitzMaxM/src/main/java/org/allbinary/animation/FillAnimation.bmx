' Generated Code Do Not Modify
' package org.allbinary.animation
' juses IndexedAnimation AnimationBehavior BasicColor Graphics

Type FillAnimation Extends IndexedAnimation
    Field pixelBuffer_FillAnimation:Int[]
    Field width_FillAnimation:Int
    Field height_FillAnimation:Int
    

    Method jinit_FillAnimation:FillAnimation(pixelBuffer:Int[], width:Int, height:Int, animationBehavior_l:AnimationBehavior)
        Self.jinit_IndexedAnimation(animationBehavior_l)
        Self.width_FillAnimation = 100
        Self.height_FillAnimation = 100
        Self.pixelBuffer_FillAnimation = pixelBuffer
        Return Self
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Local changed:Int = False
        If (Self.getBasicColorP() = Null) Or (Self.getBasicColorP().intValue() <> basicColor_l.intValue()) Then
            changed = True
        End If
        Super.setBasicColorP(basicColor_l)
        If changed Then
            Self.updateModifiers()
        End If
    End Method
    

    Method changeBasicColor(basicColor_l:BasicColor)
        Local changed:Int = False
        If (Self.getChangeBasicColor() = Null) Or (Self.getChangeBasicColor().intValue() <> basicColor_l.intValue()) Then
            changed = True
        End If
        Super.changeBasicColor(basicColor_l)
        If changed Then
            Self.updateModifiers()
        End If
    End Method
    

    Method setAlpha(alpha:Int)
        Local changed:Int = False
        If Self.alphaP <> alpha Then
            changed = True
        End If
        Super.setAlpha(alpha)
        If changed Then
            Self.updateModifiers()
        End If
    End Method
    

    Method setScale(scaleX:Float, scaleY:Float)
    End Method
    

    Method setMaxScale(maxScaleX:Float, maxScaleY:Float)
    End Method
    

    Method updateModifiers()
    End Method
    

    Method paint(g:Graphics)
        g.drawRGB(Self.pixelBuffer_FillAnimation, 0, Self.width_FillAnimation, 0, 0, Self.width_FillAnimation, Self.height_FillAnimation, True)
    End Method
End Type

Type FillAnimation_S
    Global jinst:FillAnimation_S

    Function jc:FillAnimation_S()
        If jinst = Null Then
            jinst = New FillAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

