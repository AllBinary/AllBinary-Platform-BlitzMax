' Generated Code Do Not Modify
' package org.allbinary.animation
' juses AnimationInterface OpenGLSurfaceChangedInterface BasicColorSetUtil BasicColorFactory BasicColor Exception Graphics GL

Type Animation Extends JObject Implements AnimationInterface, OpenGLSurfaceChangedInterface
    Field basicSetColorUtil:BasicColorSetUtil
    Field basicColor_t:BasicColor
    Field colorP:Int
    Field changeBasicColorP:BasicColor
    Field changeColorP:Int
    Field alphaP:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Animation()
        Self.basicSetColorUtil = BasicColorSetUtil_S.getInstance()
        Self.basicColor_t = BasicColorFactory_S.getInstance().WHITE
        Self.changeBasicColorP = BasicColorFactory_S.getInstance().NULL_COLOR
    End Method
    

    Method jinit_Animation:Animation()
        Self.jfields_Animation()
        Return Self
    End Method
    

    Method setAlpha(alpha:Int)
        Self.alphaP = alpha
    End Method
    

    Method nextFrame()
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Local jhaN67933:BasicColor = Self.getBasicColorP(); Self.basicSetColorUtil.setBasicColorP3(graphics_l, jhaN67933, Self.getColor())
    End Method
    

    Method paintThreedXYZ(graphics_l:Graphics, x:Int, y:Int, z:Int)
    End Method
    

    Method isThreed:Int()
        Return False
    End Method
    

    Method getBasicColorP:BasicColor()
        Return Self.basicColor_t
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Self.basicColor_t = basicColor_l
        Self.colorP = Self.basicColor_t.intValue()
    End Method
    

    Method setBackgroundBasicColorP(basicColor_l:BasicColor)
    End Method
    

    Method getChangeBasicColor:BasicColor()
        Return Self.changeBasicColorP
    End Method
    

    Method changeBasicColor(basicColor_l:BasicColor)
        Self.changeBasicColorP = basicColor_l
        Self.changeColorP = Self.changeBasicColorP.intValue()
    End Method
    

    Method getChangeColor:Int()
        Return Self.changeColorP
    End Method
    

    Method getColor:Int()
        Return Self.colorP
    End Method
    

    Method setScale(scaleX:Float, scaleY:Float)
    End Method
    

    Method setMaxScale(maxScaleX:Float, maxScaleY:Float)
    End Method
    

    Method set(gl_l:GL)
    End Method
    

    Method setDx(dx:Int)
    End Method
    

    Method getDx:Int()
        Return 0
    End Method
    

    Method setDy(dy:Int)
    End Method
    

    Method getDy:Int()
        Return 0
    End Method
End Type

Type Animation_S
    Global jinst:Animation_S

    Function jc:Animation_S()
        If jinst = Null Then
            jinst = New Animation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

