' Generated Code Do Not Modify
' package org.allbinary.game.layer.item
' juses Animation UpdateMyFontInterface Image UpdateMyFontProcessor MyFontProcessor Font Graphics

Type RTSLayerTextAnimation Extends Animation Implements UpdateMyFontInterface
    Field image_RTSLayerTextAnimation_t:Image
    Field text_RTSLayerTextAnimation:String
    Field myFontProcessor_RTSLayerTextAnimation_t:MyFontProcessor
    Field fontHeight_RTSLayerTextAnimation:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RTSLayerTextAnimation()
        Self.myFontProcessor_RTSLayerTextAnimation_t = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
        Self.fontHeight_RTSLayerTextAnimation = 0
    End Method
    

    Method jinit_RTSLayerTextAnimation:RTSLayerTextAnimation(text:String, image_l:Image)
        Self.jinit_Animation()
        Self.jfields_RTSLayerTextAnimation()
        Self.text_RTSLayerTextAnimation = text
        Self.image_RTSLayerTextAnimation_t = image_l
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Self.fontHeight_RTSLayerTextAnimation = font_l.getHeight()
        Self.myFontProcessor_RTSLayerTextAnimation_t = MyFontProcessor(MyFontProcessor_S.getInstance())
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Self.myFontProcessor_RTSLayerTextAnimation_t.process(graphics_l)
        Super.paintXY(graphics_l, x, y)
        Local adjustedCostY:Int = Self.image_RTSLayerTextAnimation_t.getHeight() - Self.fontHeight_RTSLayerTextAnimation
        graphics_l.drawString(Self.text_RTSLayerTextAnimation, x, y + adjustedCostY, 0)
    End Method
End Type

Type RTSLayerTextAnimation_S
    Global jinst:RTSLayerTextAnimation_S

    Function jc:RTSLayerTextAnimation_S()
        If jinst = Null Then
            jinst = New RTSLayerTextAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

