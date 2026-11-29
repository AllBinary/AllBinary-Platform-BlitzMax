' Generated Code Do Not Modify
' package org.allbinary.graphics.color
' juses JMath Color

Type ColorUtil Extends JObject

    Method jinit_ColorUtil:ColorUtil()
        Return Self
    End Method
    

    Method isGreyishOrWhiteLike:Int(color_l:Color)
        If ((JMath_S.abs(color_l.getRed() - color_l.getGreen()) > 20) Or (JMath_S.abs(color_l.getRed() - color_l.getBlue()) > 20)) Or (JMath_S.abs(color_l.getGreen() - color_l.getBlue()) > 20) Then
            Return False
        End If
        Return True
    End Method
    

    Method isDark:Int(color_l:Color)
        If ((color_l.getRed() < $77) And (color_l.getRed() < $77)) And (color_l.getRed() < $77) Then
            Return True
        End If
        Return False
    End Method
End Type

Type ColorUtil_S
    Global jinst:ColorUtil_S
    Field instance:ColorUtil

    Function jc:ColorUtil_S()
        If jinst = Null Then
            jinst = New ColorUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ColorUtil.jinit_ColorUtil()
    End Method
    

    Function getInstance:ColorUtil()
        Return ColorUtil_S.jc().instance
    End Function
End Type

