' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.hud.basic.time
' juses BasicHud BasicColor HudTimer Exception PrimitiveLongSingleton Font MyFontProcessor Graphics

Type TimeHudWidget Extends BasicHud
    Field TIME_STRING_TimeHudWidget:String
    Field TIME_CHAR_ARRAY_TimeHudWidget:Int[]
    Field offset_TimeHudWidget:Int
    Field string__TimeHudWidget:Int[]
    Field totalDigits_TimeHudWidget:Int
    Field timer_TimeHudWidget_t:HudTimer

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TimeHudWidget()
        Self.TIME_STRING_TimeHudWidget = "Time "
        Self.TIME_CHAR_ARRAY_TimeHudWidget = [Int(Asc("T")), Int(Asc("i")), Int(Asc("m")), Int(Asc("e")), Int(Asc(" "))]
        Self.string__TimeHudWidget = PrimitiveLongSingleton_S.getInstance().ZERO
        Self.totalDigits_TimeHudWidget = 1
    End Method
    

    Method jinit_TimeHudWidget:TimeHudWidget(location:Int, direction:Int, bufferZone:Int, basicColor_l:BasicColor, timer:HudTimer)
        Self.jinit_BasicHud(location, direction, bufferZone, basicColor_l)
        Self.jfields_TimeHudWidget()
        Self.timer_TimeHudWidget_t = timer
        Self.set()
        Self.updateMaxHeight = 14
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Self.updateMaxWidth = font_l.getSize() * 5
        Self.offset_TimeHudWidget = font_l.stringWidth(Self.TIME_STRING_TimeHudWidget) + MyFontProcessor_S.defaultStringWidth(font_l, 3)
        Super.updateMeasurement(graphics_l)
    End Method
    

    Method update()
        Self.timer_TimeHudWidget_t.update()
        Self.set()
    End Method
    

    Method set()
        Self.string__TimeHudWidget = Self.timer_TimeHudWidget_t.getTimeChars()
        Self.totalDigits_TimeHudWidget = Self.timer_TimeHudWidget_t.getCurrentTotalDigits()
    End Method
    

    Method getTimer:HudTimer()
        Return Self.timer_TimeHudWidget_t
    End Method
    

    Method paint(graphics_l:Graphics)
        Super.paintDX(graphics_l, Self.TIME_CHAR_ARRAY_TimeHudWidget, 0, Self.TIME_CHAR_ARRAY_TimeHudWidget.Length, Self.string__TimeHudWidget, 0, Self.totalDigits_TimeHudWidget, Self.offset_TimeHudWidget)
    End Method
End Type

Type TimeHudWidget_S
    Global jinst:TimeHudWidget_S

    Function jc:TimeHudWidget_S()
        If jinst = Null Then
            jinst = New TimeHudWidget_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:TimeHudWidget(location:Int, direction:Int, basicColor_l:BasicColor, timer:HudTimer)
        Return New TimeHudWidget.jinit_TimeHudWidget(location, direction, 2, basicColor_l, timer)
    End Function
End Type

