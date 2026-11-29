' Generated Code Do Not Modify
' package org.allbinary.graphics.color
' juses BasicColorFactory BasicColor

Type ColorTemperatureUtil Extends JObject
    Field basicColorFactory_ColorTemperatureUtil_t:BasicColorFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ColorTemperatureUtil()
        Self.basicColorFactory_ColorTemperatureUtil_t = BasicColorFactory_S.getInstance()
    End Method

    Method jinit_ColorTemperatureUtil:ColorTemperatureUtil()
        Self.jfields_ColorTemperatureUtil()
        Return Self
    End Method
    

    Method getBasicColor:BasicColor(thirdTemp:Int)
        Local basicColor_l:BasicColor = Self.basicColorFactory_ColorTemperatureUtil_t.RED
        If thirdTemp > 3700 Then
            basicColor_l = Self.basicColorFactory_ColorTemperatureUtil_t.PURPLE
        ElseIf thirdTemp > 3200 Then
            basicColor_l = Self.basicColorFactory_ColorTemperatureUtil_t.BLUE
        ElseIf thirdTemp > 2700 Then
            basicColor_l = Self.basicColorFactory_ColorTemperatureUtil_t.PUCE
        ElseIf thirdTemp > 2200 Then
            basicColor_l = Self.basicColorFactory_ColorTemperatureUtil_t.WHITE
        ElseIf thirdTemp > 1700 Then
            basicColor_l = Self.basicColorFactory_ColorTemperatureUtil_t.GREEN
        ElseIf thirdTemp > 1200 Then
            basicColor_l = Self.basicColorFactory_ColorTemperatureUtil_t.YELLOW
        ElseIf thirdTemp > 700 Then
            basicColor_l = Self.basicColorFactory_ColorTemperatureUtil_t.ORANGE
        End If
        Return basicColor_l
    End Method
End Type

Type ColorTemperatureUtil_S
    Global jinst:ColorTemperatureUtil_S
    Field instance:ColorTemperatureUtil

    Function jc:ColorTemperatureUtil_S()
        If jinst = Null Then
            jinst = New ColorTemperatureUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ColorTemperatureUtil.jinit_ColorTemperatureUtil()
    End Method
    

    Function getInstance:ColorTemperatureUtil()
        Return ColorTemperatureUtil_S.jc().instance
    End Function
End Type

