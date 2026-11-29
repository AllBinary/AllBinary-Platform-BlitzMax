' Generated Code Do Not Modify
' package org.allbinary.game.input.event
' juses GameKeyEvent

Type GameKeyEventUtil Extends JObject
    

    Method jinit_GameKeyEventUtil:GameKeyEventUtil()
        Return Self
    End Method
End Type

Type GameKeyEventUtil_S
    Global jinst:GameKeyEventUtil_S

    Function jc:GameKeyEventUtil_S()
        If jinst = Null Then
            jinst = New GameKeyEventUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getKey:Int(anyType:Object)
        Local gameKeyEvent_l:GameKeyEvent = GameKeyEvent(anyType)
        Return gameKeyEvent_l.getKey()
    End Function
End Type

