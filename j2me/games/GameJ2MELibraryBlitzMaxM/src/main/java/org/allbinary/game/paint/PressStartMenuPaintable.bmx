' Generated Code Do Not Modify
' package org.allbinary.game.paint
' juses Paintable UpdateMyFontInterface DisplayInfoSingleton UpdateMyFontProcessor MyFontProcessor StringUtil TimeDelayHelper TouchScreenFactory AppletUtil Anchor Font Graphics

Type PressStartMenuPaintable Extends Paintable Implements UpdateMyFontInterface
    Field displayInfo_PressStartMenuPaintable:DisplayInfoSingleton
    Field PRESS_START_PressStartMenuPaintable:String
    Field KEY_START_PressStartMenuPaintable:String
    Field MENU_START_PressStartMenuPaintable:String
    Field myFontProcessor_PressStartMenuPaintable_t:MyFontProcessor
    Field startString_PressStartMenuPaintable:String
    Field timeDelayHelper_PressStartMenuPaintable_t:TimeDelayHelper
    Field flash_PressStartMenuPaintable:Int
    Field anchor_PressStartMenuPaintable:Int
    Field beginWidth_PressStartMenuPaintable:Int
    Field line_PressStartMenuPaintable:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PressStartMenuPaintable()
        Self.displayInfo_PressStartMenuPaintable = DisplayInfoSingleton_S.getInstance()
        Self.PRESS_START_PressStartMenuPaintable = "Press Screen To Start"
        Self.KEY_START_PressStartMenuPaintable = "Press or Click F2 To Begin"
        Self.MENU_START_PressStartMenuPaintable = "Press Start From The Menu To Begin"
        Self.myFontProcessor_PressStartMenuPaintable_t = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
        Self.startString_PressStartMenuPaintable = StringUtil_S.getInstance().EMPTY_STRING
        Self.timeDelayHelper_PressStartMenuPaintable_t = New TimeDelayHelper.jinit_TimeDelayHelper(1100)
        Self.anchor_PressStartMenuPaintable = Anchor_S.jc().TOP_LEFT
    End Method
    

    Method jinit_PressStartMenuPaintable:PressStartMenuPaintable()
        Self.jinit_Paintable()
        Self.jfields_PressStartMenuPaintable()
        If TouchScreenFactory_S.getInstance().isTouch() Then
            Self.startString_PressStartMenuPaintable = Self.PRESS_START_PressStartMenuPaintable
        ElseIf AppletUtil_S.isAppletLoader(Self) Then
            Self.startString_PressStartMenuPaintable = Self.KEY_START_PressStartMenuPaintable
        Else
            Self.startString_PressStartMenuPaintable = Self.MENU_START_PressStartMenuPaintable
        End If
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Self.beginWidth_PressStartMenuPaintable = (graphics_l.getFont().stringWidth(Self.startString_PressStartMenuPaintable) Sar 1)
        Self.line_PressStartMenuPaintable = (4 * MyFontProcessor_S.defaultCharWidth(font_l)) + (font_l.getHeight() Sar 1)
        Self.myFontProcessor_PressStartMenuPaintable_t = MyFontProcessor_S.getInstance()
    End Method
    

    Method paint(graphics_l:Graphics)
        If Self.timeDelayHelper_PressStartMenuPaintable_t.isTimeTNT() Then
            If Self.isFlash() Then
                Self.setFlash(False)
            Else
                Self.setFlash(True)
            End If
        End If
        If Self.isFlash() Then
            Self.myFontProcessor_PressStartMenuPaintable_t.process(graphics_l)
            Local jhaN70850:Int = Self.displayInfo_PressStartMenuPaintable.getLastHalfWidth() - Self.beginWidth_PressStartMenuPaintable; graphics_l.drawString(Self.startString_PressStartMenuPaintable, jhaN70850, Self.displayInfo_PressStartMenuPaintable.getLastHeight() - Self.line_PressStartMenuPaintable, Self.anchor_PressStartMenuPaintable)
        End If
    End Method
    

    Method setFlash(flash:Int)
        Self.flash_PressStartMenuPaintable = flash
    End Method
    

    Method isFlash:Int()
        Return Self.flash_PressStartMenuPaintable
    End Method
End Type

Type PressStartMenuPaintable_S
    Global jinst:PressStartMenuPaintable_S

    Function jc:PressStartMenuPaintable_S()
        If jinst = Null Then
            jinst = New PressStartMenuPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

