' Generated Code Do Not Modify
' package org.allbinary.animation.text
' juses AnimationInterfaceFactoryInterface LogUtil ScaleProperties ABToGBUtil AllBinaryGameCanvas Font CustomTextBox2 StringUtil TextField CustomTextBox CustomTextBoxIndexedAnimation Animation Exception

Type CustomTextBoxIndexedAnimationFactory Extends JObject Implements AnimationInterfaceFactoryInterface
    Field logUtil_t:LogUtil
    Field scaleProperties_t:ScaleProperties
    Field maxLength_CustomTextBoxIndexedAnimationFactory:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CustomTextBoxIndexedAnimationFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_CustomTextBoxIndexedAnimationFactory:CustomTextBoxIndexedAnimationFactory(fontSize:Int, maxLength:Int)
        Self.jfields_CustomTextBoxIndexedAnimationFactory()
        Self.scaleProperties_t = New ScaleProperties.jinit_ScaleProperties()
        Self.scaleProperties_t.scaleHeight = fontSize
        Self.maxLength_CustomTextBoxIndexedAnimationFactory = maxLength
        Return Self
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Local abToGBUtil_l:ABToGBUtil = ABToGBUtil_S.getInstance()
        Local abCanvas:AllBinaryGameCanvas = jcast_CustomTextBoxIndexedAnimationFactory_allbinarygamecanvas(abToGBUtil_l.abCanvas)
        Local font_l:Font = Font_S.getFont(Font_S.jc().FACE_SYSTEM, Font_S.jc().STYLE_PLAIN, Self.scaleProperties_t.scaleHeight)
        Local customTextBox_l:CustomTextBox = New CustomTextBox2.jinit_CustomTextBox2(abCanvas.getCustomCommandListener(), StringUtil_S.getInstance().EMPTY_STRING, StringUtil_S.getInstance().EMPTY_STRING, Self.maxLength_CustomTextBoxIndexedAnimationFactory, TextField_S.jc().ANY, font_l, abCanvas.getLayerManager().getBackgroundBasicColor(), abCanvas.getLayerManager().getForegroundBasicColor())
        Return New CustomTextBoxIndexedAnimation.jinit_CustomTextBoxIndexedAnimation(customTextBox_l)
    End Method
    

    Method setInitialScale(scaleProperties_l:ScaleProperties)
        Local fontSize:Int = Self.scaleProperties_t.scaleHeight
        Self.scaleProperties_t = scaleProperties_l
        If Self.scaleProperties_t.scaleHeight < 6 Then
            Self.scaleProperties_t.scaleHeight = fontSize
        End If
    End Method
End Type

Type CustomTextBoxIndexedAnimationFactory_S
    Global jinst:CustomTextBoxIndexedAnimationFactory_S

    Function jc:CustomTextBoxIndexedAnimationFactory_S()
        If jinst = Null Then
            jinst = New CustomTextBoxIndexedAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_CustomTextBoxIndexedAnimationFactory_allbinarygamecanvas:AllBinaryGameCanvas(o:Object)
    Return AllBinaryGameCanvas(o)
End Function

