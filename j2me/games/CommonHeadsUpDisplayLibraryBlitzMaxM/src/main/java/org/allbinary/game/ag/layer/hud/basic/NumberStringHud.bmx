' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.hud.basic
' juses BasicHud PaintableInterface PrimitiveLongUtil PrimitiveLongSingleton RuntimeException BasicHudFactory BasicColor Font MyFontProcessor Graphics

Type NumberStringHud Extends BasicHud Implements PaintableInterface
    Field primitiveLongUtil_NumberStringHud_t:PrimitiveLongUtil
    Field prependString_NumberStringHud:String
    Field PREPEND_STRING_NumberStringHud:Int[]
    Field value_NumberStringHud:Int
    Field max_NumberStringHud:Int
    Field offset_NumberStringHud:Int
    Field valueString_NumberStringHud:Int[]
    Field valueTotalDigits_NumberStringHud:Int
    

    Method jinit_NumberStringHud:NumberStringHud(prependString:String, max:Int, location:Int, direction:Int, bufferZone:Int, basicColor_l:BasicColor)
        Self.jinit_BasicHud(location, direction, bufferZone, basicColor_l)
        Self.prependString_NumberStringHud = prependString
        Self.PREPEND_STRING_NumberStringHud = JR.string_toCharArray(prependString)
        Self.valueString_NumberStringHud = Int[](JR.agetO(PrimitiveLongSingleton_S.getInstance().NUMBER_CHAR_ARRAYS, 0))
        Self.primitiveLongUtil_NumberStringHud_t = PrimitiveLongUtil_S.createPowerOfTen(max + 1)
        Self.max_NumberStringHud = max
        Self.value_NumberStringHud = 0
        If direction = 0 Then
            Throw New RuntimeException.jinit_RuntimeException(BasicHudFactory_S.getInstance().DIRECTION_EXCEPTION)
        End If
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Self.offset_NumberStringHud = font_l.stringWidth(Self.prependString_NumberStringHud) + MyFontProcessor_S.defaultCharWidth(font_l)
        Super.updateMeasurement(graphics_l)
    End Method
    

    Method get:Int()
        Return Self.value_NumberStringHud
    End Method
    

    Method add(value:Int)
        Self.set(Self.value_NumberStringHud + value)
    End Method
    

    Method set(value:Int)
        Self.value_NumberStringHud = value
        If Self.value_NumberStringHud > Self.max_NumberStringHud Then
            Self.value_NumberStringHud = 0
        End If
        Self.valueString_NumberStringHud = Self.primitiveLongUtil_NumberStringHud_t.getCharArray(Self.value_NumberStringHud)
        Self.valueTotalDigits_NumberStringHud = Self.primitiveLongUtil_NumberStringHud_t.getCurrentTotalDigits()
    End Method
    

    Method reduce(value:Int)
        Self.set(Self.value_NumberStringHud - value)
    End Method
    

    Method paint(graphics_l:Graphics)
        Super.paintDX(graphics_l, Self.PREPEND_STRING_NumberStringHud, 0, Self.PREPEND_STRING_NumberStringHud.Length, Self.valueString_NumberStringHud, 0, Self.valueTotalDigits_NumberStringHud, Self.offset_NumberStringHud)
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Self.myFontProcessor_t.process(graphics_l)
        Local charArray:Int[] = Self.PREPEND_STRING_NumberStringHud
        Local len_:Int = Self.PREPEND_STRING_NumberStringHud.Length
        Local charArray2:Int[] = Self.valueString_NumberStringHud
        Local len2:Int = Self.valueTotalDigits_NumberStringHud
        Self.basicSetColorUtil.setBasicColorP(graphics_l, Self.getBasicColorP())
        graphics_l.drawChars(charArray, 0, len_, x, y, 0)
        graphics_l.drawChars(charArray2, 0, len2, x - Self.offset_NumberStringHud, y, 0)
    End Method
    

    Method paintThreed(graphics_l:Graphics)
    End Method
End Type

Type NumberStringHud_S
    Global jinst:NumberStringHud_S

    Function jc:NumberStringHud_S()
        If jinst = Null Then
            jinst = New NumberStringHud_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

