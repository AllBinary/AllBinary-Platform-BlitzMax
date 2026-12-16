' Generated Code Do Not Modify
' package org.allbinary.game.layer.hud.basic
' juses BasicHud PrimitiveLongSingleton PrimitiveLongUtil BasicColor Exception Font MathUtil MyFontProcessor Graphics OpenGLFeatureUtil

Type VelocityWidget Extends BasicHud
    Field KILOMETERS_PER_HOUR_STR_VelocityWidget:Int[]
    Field totalChars_VelocityWidget:Int
    Field velocity_VelocityWidget:Int
    Field maxVelocity_VelocityWidget:Int
    Field string__VelocityWidget:Int[]
    Field totalDigits_VelocityWidget:Int
    Field powerOfTenVelocity_VelocityWidget:Int
    Field primitiveLongUtil_VelocityWidget_t:PrimitiveLongUtil
    Field offset_VelocityWidget:Int
    Field offset2_VelocityWidget:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_VelocityWidget()
        Self.KILOMETERS_PER_HOUR_STR_VelocityWidget = [Int(Asc(" ")), Int(Asc("k")), Int(Asc("m")), Int(Asc("/")), Int(Asc("h"))]
        Self.totalChars_VelocityWidget = Self.KILOMETERS_PER_HOUR_STR_VelocityWidget.Length
        Self.string__VelocityWidget = PrimitiveLongSingleton_S.getInstance().ZERO
        Self.totalDigits_VelocityWidget = 1
        Self.offset_VelocityWidget = 0
        Self.offset2_VelocityWidget = 0
    End Method
    

    Method jinit_VelocityWidget:VelocityWidget(powerOfTenVelocity:Int, location:Int, direction:Int, basicColor_l:BasicColor)
        Self.jinit_BasicHud(location, direction, 2, basicColor_l)
        Self.jfields_VelocityWidget()
        Self.powerOfTenVelocity_VelocityWidget = powerOfTenVelocity
        Self.maxVelocity_VelocityWidget = powerOfTenVelocity
        Self.velocity_VelocityWidget = 0
        Self.primitiveLongUtil_VelocityWidget_t = PrimitiveLongUtil(PrimitiveLongUtil_S.createPowerOfTen(powerOfTenVelocity))
        Self.updateMaxHeight = 14
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Self.updateMaxWidth = font_l.getSize() * ((5 + MathUtil_S.getInstance().getTotalDigits(Self.powerOfTenVelocity_VelocityWidget)) + 1)
        Super.updateMeasurement(graphics_l)
        Self.offset_VelocityWidget = MyFontProcessor_S.defaultStringWidth(font_l, Self.primitiveLongUtil_VelocityWidget_t.getMaxDigits()) + MyFontProcessor_S.defaultStringWidth(font_l, 2)
        Self.offset2_VelocityWidget = (Self.offset_VelocityWidget - MyFontProcessor_S.defaultStringWidth(font_l, Self.totalDigits_VelocityWidget)) - MyFontProcessor_S.defaultStringWidth(font_l, 2)
    End Method
    

    Method get:Int()
        Return Self.velocity_VelocityWidget
    End Method
    

    Method add(value:Int)
        Self.set(Self.velocity_VelocityWidget + value)
    End Method
    

    Method set(value:Int)
        Local lastVelocity:Int = Self.velocity_VelocityWidget
        Self.velocity_VelocityWidget = value
        If Self.velocity_VelocityWidget > Self.maxVelocity_VelocityWidget Then
            Self.velocity_VelocityWidget = 0
        End If
        If lastVelocity <> Self.velocity_VelocityWidget Then
            Self.string__VelocityWidget = Self.primitiveLongUtil_VelocityWidget_t.getCharArray(Self.velocity_VelocityWidget * 18)
            If OpenGLFeatureUtil_S.getInstance().isAnyThreed() Then
                Self.totalDigits_VelocityWidget = Self.primitiveLongUtil_VelocityWidget_t.getCurrentTotalDigits() + 1
            Else
                Self.totalDigits_VelocityWidget = Self.primitiveLongUtil_VelocityWidget_t.getCurrentTotalDigits()
            End If
            Self.myFontProcessor_t = Self.updateMyFontProcessor
        End If
    End Method
    

    Method reduce(value:Int)
        Self.set(Self.velocity_VelocityWidget - value)
    End Method
    

    Method paint(graphics_l:Graphics)
        Super.paintDXY(graphics_l, Self.string__VelocityWidget, 0, Self.totalDigits_VelocityWidget, Self.KILOMETERS_PER_HOUR_STR_VelocityWidget, 0, Self.totalChars_VelocityWidget, Self.offset2_VelocityWidget, Self.offset_VelocityWidget)
    End Method
End Type

Type VelocityWidget_S
    Global jinst:VelocityWidget_S

    Function jc:VelocityWidget_S()
        If jinst = Null Then
            jinst = New VelocityWidget_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

