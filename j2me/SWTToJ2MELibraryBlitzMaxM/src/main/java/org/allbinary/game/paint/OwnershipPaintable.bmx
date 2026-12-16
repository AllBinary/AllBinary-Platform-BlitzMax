' Generated Code Do Not Modify
' package org.allbinary.game.paint
' juses Paintable UpdateMyFontInterface LogUtil DisplayInfoSingleton UpdateMyFontProcessor MyFontProcessor BasicColorFactory BasicColor Anchor Font Graphics

Type OwnershipPaintable Extends Paintable Implements UpdateMyFontInterface
    Field logUtil_t:LogUtil
    Field displayInfo_OwnershipPaintable:DisplayInfoSingleton
    Field myFontProcessor_OwnershipPaintable_t:MyFontProcessor
    Field COPYRIGHT_OwnershipPaintable:String
    Field basicColor_OwnershipPaintable_t:BasicColor
    Field color_OwnershipPaintable:Int
    Field anchor_OwnershipPaintable:Int
    Field COPYRIGHT_Y_OwnershipPaintable:Int
    Field beginWidth_OwnershipPaintable:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OwnershipPaintable()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.displayInfo_OwnershipPaintable = DisplayInfoSingleton_S.getInstance()
        Self.myFontProcessor_OwnershipPaintable_t = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
        Self.COPYRIGHT_OwnershipPaintable = "AllBinary Copyright (c) 2011"
        Self.basicColor_OwnershipPaintable_t = BasicColorFactory_S.getInstance().WHITE
        Self.color_OwnershipPaintable = Self.basicColor_OwnershipPaintable_t.intValue()
        Self.anchor_OwnershipPaintable = Anchor_S.jc().TOP_LEFT
    End Method
    

    Method jinit_OwnershipPaintable:OwnershipPaintable()
        Self.jinit_Paintable()
        Self.jfields_OwnershipPaintable()
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Self.COPYRIGHT_Y_OwnershipPaintable = 2 * font_l.getHeight()
        Self.beginWidth_OwnershipPaintable = (font_l.stringWidth(Self.COPYRIGHT_OwnershipPaintable) Sar 1)
        Self.myFontProcessor_OwnershipPaintable_t = MyFontProcessor(MyFontProcessor_S.getInstance())
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Self.basicColor_OwnershipPaintable_t = basicColor_l
        Self.color_OwnershipPaintable = basicColor_l.intValue()
    End Method
    

    Method getBasicColorP:BasicColor()
        Return Self.basicColor_OwnershipPaintable_t
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.myFontProcessor_OwnershipPaintable_t.process(graphics_l)
        graphics_l.setColor(Self.color_OwnershipPaintable)
        Local halfWidth:Int = Self.displayInfo_OwnershipPaintable.getLastHalfWidth()
        Local height:Int = Self.displayInfo_OwnershipPaintable.getLastHeight()
        graphics_l.drawString(Self.COPYRIGHT_OwnershipPaintable, halfWidth - Self.beginWidth_OwnershipPaintable, height - Self.COPYRIGHT_Y_OwnershipPaintable, Self.anchor_OwnershipPaintable)
    End Method
End Type

Type OwnershipPaintable_S
    Global jinst:OwnershipPaintable_S

    Function jc:OwnershipPaintable_S()
        If jinst = Null Then
            jinst = New OwnershipPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:OwnershipPaintable()
        Return New OwnershipPaintable.jinit_OwnershipPaintable()
    End Function
End Type

