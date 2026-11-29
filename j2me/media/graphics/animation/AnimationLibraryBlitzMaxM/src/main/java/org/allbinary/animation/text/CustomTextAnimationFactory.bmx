' Generated Code Do Not Modify
' package org.allbinary.animation.text
' juses AnimationInterfaceFactoryInterface AnimationBehaviorFactory LogUtil BasicColorFactory BasicColor Font ScaleProperties CustomTextAnimation AdjustCustomTextAnimation Animation Exception

Type CustomTextAnimationFactory Extends JObject Implements AnimationInterfaceFactoryInterface
    Field logUtil_t:LogUtil
    Field animationBehaviorFactory_CustomTextAnimationFactory_t:AnimationBehaviorFactory
    Field basicColor_t:BasicColor
    Field text_CustomTextAnimationFactory:String
    Field initScaleHeight_CustomTextAnimationFactory:Int
    Field dx:Int
    Field dy:Int
    Field font_t:Font
    Field scaleProperties_t:ScaleProperties

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CustomTextAnimationFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.basicColor_t = BasicColorFactory_S.getInstance().BLACK
        Self.dx = 0
        Self.dy = 0
    End Method
    

    Method jinit_CustomTextAnimationFactory:CustomTextAnimationFactory(text:String, fontSize:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Self.jfields_CustomTextAnimationFactory()
        Self.scaleProperties_t = New ScaleProperties.jinit_ScaleProperties()
        Self.text_CustomTextAnimationFactory = text
        Self.scaleProperties_t.scaleHeight = fontSize - (fontSize / 4)
        Self.initScaleHeight_CustomTextAnimationFactory = Self.scaleProperties_t.scaleHeight
        Self.animationBehaviorFactory_CustomTextAnimationFactory_t = animationBehaviorFactory_l
        Self.font_t = Font_S.getFont(Font_S.jc().FACE_SYSTEM, Font_S.jc().STYLE_PLAIN, Self.initScaleHeight_CustomTextAnimationFactory)
        Return Self
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Local customTextAnimation_l:CustomTextAnimation
        If (Self.dx <> 0) Or (Self.dy <> 0) Then
            customTextAnimation_l = New AdjustCustomTextAnimation.jinit_AdjustCustomTextAnimation(Self.text_CustomTextAnimationFactory, Self.scaleProperties_t.scaleHeight, Self.dx, Self.dy, Self.animationBehaviorFactory_CustomTextAnimationFactory_t.getOrCreateInstance())
        Else
            customTextAnimation_l = New CustomTextAnimation.jinit_CustomTextAnimation(Self.text_CustomTextAnimationFactory, Self.scaleProperties_t.scaleHeight, Self.animationBehaviorFactory_CustomTextAnimationFactory_t.getOrCreateInstance())
        End If
        customTextAnimation_l.setBasicColorP(Self.basicColor_t)
        Return customTextAnimation_l
    End Method
    

    Method setInitialScale(scaleProperties_l:ScaleProperties)
    End Method
    

    Method getWidth:Int()
        Return Self.font_t.stringWidth(Self.text_CustomTextAnimationFactory)
    End Method
    

    Method getHeight:Int()
        Return Self.font_t.getHeight()
    End Method
End Type

Type CustomTextAnimationFactory_S
    Global jinst:CustomTextAnimationFactory_S

    Function jc:CustomTextAnimationFactory_S()
        If jinst = Null Then
            jinst = New CustomTextAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createDXY:CustomTextAnimationFactory(text:String, fontSize:Int, dx:Int, dy:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Local customTextAnimationFactory_l:CustomTextAnimationFactory = New CustomTextAnimationFactory.jinit_CustomTextAnimationFactory(text, fontSize, animationBehaviorFactory_l)
        customTextAnimationFactory_l.dx = dx
        customTextAnimationFactory_l.dy = dy
        Return customTextAnimationFactory_l
    End Function
End Type

