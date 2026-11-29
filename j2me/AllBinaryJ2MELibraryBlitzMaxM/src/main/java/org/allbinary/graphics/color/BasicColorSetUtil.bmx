' Generated Code Do Not Modify
' package org.allbinary.graphics.color
' juses Graphics BasicColor

Type BasicColorSetUtil Extends JObject
    

    Method jinit_BasicColorSetUtil:BasicColorSetUtil()
        Return Self
    End Method
    

    Method setBasicColorP(graphics_l:Graphics, basicColor_l:BasicColor)
        graphics_l.setColor(basicColor_l.intValue())
    End Method
    

    Method setBasicColorP3(graphics_l:Graphics, basicColor_l:BasicColor, value:Int)
        graphics_l.setColor(value)
    End Method
End Type

Type BasicColorSetUtil_S
    Global jinst:BasicColorSetUtil_S
    Field instance:BasicColorSetUtil

    Function jc:BasicColorSetUtil_S()
        If jinst = Null Then
            jinst = New BasicColorSetUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BasicColorSetUtil.jinit_BasicColorSetUtil()
    End Method
    

    Function getInstance:BasicColorSetUtil()
        Return BasicColorSetUtil_S.jc().instance
    End Function
End Type

