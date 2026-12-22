' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses DisplayInfoSingleton PointFactory Rectangle

Type FormUtil Extends JObject

    Method jinit_FormUtil:FormUtil()
        Return Self
    End Method
    

    Method createFormRectangle:Rectangle()
        Local displayInfo:DisplayInfoSingleton = DisplayInfoSingleton_S.getInstance()
        Local pointFactory_l:PointFactory = PointFactory_S.getInstance()
        Local jhaN68622:GPoint = pointFactory_l.createXY(30, 10); Local jhaN68653:Int = displayInfo.getLastWidth() - 30; Local rectangle_l:Rectangle = New Rectangle.jinit_Rectangle(jhaN68622, jhaN68653, displayInfo.getLastHeight() - 35)
        Return rectangle_l
    End Method
End Type

Type FormUtil_S
    Global jinst:FormUtil_S
    Field instance:FormUtil

    Function jc:FormUtil_S()
        If jinst = Null Then
            jinst = New FormUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New FormUtil.jinit_FormUtil()
    End Method
    

    Function getInstance:FormUtil()
        Return FormUtil_S.jc().instance
    End Function
End Type

