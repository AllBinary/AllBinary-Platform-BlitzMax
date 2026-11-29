' Generated Code Do Not Modify
' package org.allbinary.game.layer.hud.basic
' juses BasicHud StringUtil BasicColor Exception Graphics StringMaker JInteger

Type PositionWidget Extends BasicHud
    Field position_PositionWidget:Int
    Field positionString_PositionWidget:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PositionWidget()
        Self.positionString_PositionWidget = StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method jinit_PositionWidget:PositionWidget(position:Int, location:Int, direction:Int, basicColor_l:BasicColor)
        Self.jinit_BasicHud(location, direction, 2, basicColor_l)
        Self.jfields_PositionWidget()
        Self.updateMaxHeight = 10
        Self.updateMaxWidth = 40
        Return Self
    End Method
    

    Method get:Int()
        Return Self.position_PositionWidget
    End Method
    

    Method set(position:Int)
        Self.position_PositionWidget = position
        Self.positionString_PositionWidget = PositionWidget_S.toString(Self.get())
    End Method
    

    Method paint(graphics_l:Graphics)
        Super.paintString(graphics_l, Self.positionString_PositionWidget)
    End Method
End Type

Type PositionWidget_S
    Global jinst:PositionWidget_S

    Function jc:PositionWidget_S()
        If jinst = Null Then
            jinst = New PositionWidget_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function toString:String(position:Int)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(JInteger_S.toString(position))
        If position = 1 Then
            stringBuffer.append("st")
        ElseIf position = 2 Then
            stringBuffer.append("nd")
        ElseIf position = 3 Then
            stringBuffer.append("rd")
        Else
            stringBuffer.append("th")
        End If
        Return stringBuffer.toString()
    End Function
End Type

