' Generated Code Do Not Modify
' package org.allbinary.game.layer.hud.basic
' juses BasicHud StringUtil BasicColor Exception StringMaker LapInfo Graphics

Type LapWidget Extends BasicHud
    Field LAP_STR_LapWidget:String
    Field OF_STR_LapWidget:String
    Field string__LapWidget_t:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LapWidget()
        Self.LAP_STR_LapWidget = "Lap "
        Self.OF_STR_LapWidget = " of "
        Self.string__LapWidget_t = StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method jinit_LapWidget:LapWidget(location:Int, direction:Int, basicColor_l:BasicColor)
        Self.jinit_BasicHud(location, direction, 2, basicColor_l)
        Self.jfields_LapWidget()
        Self.updateMaxHeight = 15
        Self.updateMaxWidth = 40
        Return Self
    End Method
    

    Method update(lapInfo_l:LapInfo)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.delete_(0, stringBuffer.length())
        stringBuffer.append(Self.LAP_STR_LapWidget)
        stringBuffer.appendint(lapInfo_l.getCurrentLap())
        stringBuffer.append(Self.OF_STR_LapWidget)
        stringBuffer.appendint(lapInfo_l.getTotalLaps())
        Self.string__LapWidget_t = stringBuffer.toString()
    End Method
    

    Method paint(graphics_l:Graphics)
        Super.paintString(graphics_l, Self.string__LapWidget_t)
    End Method
End Type

Type LapWidget_S
    Global jinst:LapWidget_S

    Function jc:LapWidget_S()
        If jinst = Null Then
            jinst = New LapWidget_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

