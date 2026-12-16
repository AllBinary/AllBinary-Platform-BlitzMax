' Generated Code Do Not Modify
' package org.allbinary.game.paint
' juses Paintable UpdateMyFontInterface DisplayInfoSingleton UpdateMyFontProcessor MyFontProcessor Anchor Font Graphics

Type FullScreenPaintable Extends Paintable Implements UpdateMyFontInterface
    Field displayInfo_FullScreenPaintable:DisplayInfoSingleton
    Field myFontProcessor_FullScreenPaintable_t:MyFontProcessor
    Field FULLSCREEN_TEXT_FullScreenPaintable:String
    Field anchor_FullScreenPaintable:Int
    Field Y_FullScreenPaintable:Int
    Field beginWidth_FullScreenPaintable:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_FullScreenPaintable()
        Self.displayInfo_FullScreenPaintable = DisplayInfoSingleton_S.getInstance()
        Self.myFontProcessor_FullScreenPaintable_t = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
        Self.FULLSCREEN_TEXT_FullScreenPaintable = "F11 - Toggle Fullscreen"
        Self.anchor_FullScreenPaintable = Anchor_S.jc().TOP_LEFT
    End Method
    

    Method jinit_FullScreenPaintable:FullScreenPaintable()
        Self.jinit_Paintable()
        Self.jfields_FullScreenPaintable()
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Self.Y_FullScreenPaintable = 4 * font_l.getHeight()
        Self.beginWidth_FullScreenPaintable = (font_l.stringWidth(Self.FULLSCREEN_TEXT_FullScreenPaintable) Sar 1)
        Self.myFontProcessor_FullScreenPaintable_t = MyFontProcessor(MyFontProcessor_S.getInstance())
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.myFontProcessor_FullScreenPaintable_t.process(graphics_l)
        Local halfWidth:Int = Self.displayInfo_FullScreenPaintable.getLastHalfWidth()
        Local height:Int = Self.displayInfo_FullScreenPaintable.getLastHeight()
        graphics_l.drawString(Self.FULLSCREEN_TEXT_FullScreenPaintable, halfWidth - Self.beginWidth_FullScreenPaintable, height - Self.Y_FullScreenPaintable, Self.anchor_FullScreenPaintable)
    End Method
End Type

Type FullScreenPaintable_S
    Global jinst:FullScreenPaintable_S

    Function jc:FullScreenPaintable_S()
        If jinst = Null Then
            jinst = New FullScreenPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:FullScreenPaintable()
        Return New FullScreenPaintable.jinit_FullScreenPaintable()
    End Function
End Type

