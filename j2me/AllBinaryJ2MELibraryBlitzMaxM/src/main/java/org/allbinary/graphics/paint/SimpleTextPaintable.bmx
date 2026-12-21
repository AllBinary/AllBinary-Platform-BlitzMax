' Generated Code Do Not Modify
' package org.allbinary.graphics.paint
' juses Paintable UpdateMyFontInterface DisplayInfoSingleton UpdateMyFontProcessor MyFontProcessor BasicColor Anchor Font Graphics

Type SimpleTextPaintable Extends Paintable Implements UpdateMyFontInterface
    Field displayInfoSingleton_SimpleTextPaintable_t:DisplayInfoSingleton
    Field updateMyFontProcessor_SimpleTextPaintable:MyFontProcessor
    Field myFontProcessor_SimpleTextPaintable_t:MyFontProcessor
    Field text_SimpleTextPaintable:String
    Field basicColor_SimpleTextPaintable_t:BasicColor
    Field topScoresWidth_SimpleTextPaintable:Int
    Field fontHeight_SimpleTextPaintable:Int
    Field anchor_SimpleTextPaintable:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SimpleTextPaintable()
        Self.displayInfoSingleton_SimpleTextPaintable_t = DisplayInfoSingleton_S.getInstance()
        Self.updateMyFontProcessor_SimpleTextPaintable = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
        Self.myFontProcessor_SimpleTextPaintable_t = Self.updateMyFontProcessor_SimpleTextPaintable
        Self.topScoresWidth_SimpleTextPaintable = 0
        Self.fontHeight_SimpleTextPaintable = 0
        Self.anchor_SimpleTextPaintable = Anchor_S.jc().TOP_LEFT
    End Method
    

    Method jinit_SimpleTextPaintable:SimpleTextPaintable(text:String, basicColor_l:BasicColor)
        Self.jinit_Paintable()
        Self.jfields_SimpleTextPaintable()
        Self.text_SimpleTextPaintable = text
        Self.basicColor_SimpleTextPaintable_t = basicColor_l
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Self.topScoresWidth_SimpleTextPaintable = (font_l.stringWidth(Self.text_SimpleTextPaintable) Sar 1)
        Self.fontHeight_SimpleTextPaintable = font_l.getHeight()
        Self.myFontProcessor_SimpleTextPaintable_t = MyFontProcessor_S.getInstance()
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.myFontProcessor_SimpleTextPaintable_t.process(graphics_l)
        Local width:Int = JR.ptrI(Self.displayInfoSingleton_SimpleTextPaintable_t.getLast(), Self.displayInfoSingleton_SimpleTextPaintable_t.WIDTH)[0]
        graphics_l.setColor(Self.getBasicColorP().intValue())
        graphics_l.drawString(Self.text_SimpleTextPaintable, (width Sar 1) - Self.topScoresWidth_SimpleTextPaintable, Self.fontHeight_SimpleTextPaintable, Self.anchor_SimpleTextPaintable)
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Self.basicColor_SimpleTextPaintable_t = basicColor_l
    End Method
    

    Method getBasicColorP:BasicColor()
        Return Self.basicColor_SimpleTextPaintable_t
    End Method
    

    Method setText(text:String)
        Self.text_SimpleTextPaintable = text
        Self.myFontProcessor_SimpleTextPaintable_t = Self.updateMyFontProcessor_SimpleTextPaintable
    End Method
    

    Method getText:String()
        Return Self.text_SimpleTextPaintable
    End Method
End Type

Type SimpleTextPaintable_S
    Global jinst:SimpleTextPaintable_S

    Function jc:SimpleTextPaintable_S()
        If jinst = Null Then
            jinst = New SimpleTextPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

