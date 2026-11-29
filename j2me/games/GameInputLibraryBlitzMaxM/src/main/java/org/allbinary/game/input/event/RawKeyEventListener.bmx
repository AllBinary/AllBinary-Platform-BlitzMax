' Generated Code Do Not Modify
' package org.allbinary.game.input.event
' juses

Interface RawKeyEventListener
    Method onEventRaw(keyCode:Int, deviceId:Int, repeated:Int)
End Interface

Type RawKeyEventListener_S
    Global jinst:RawKeyEventListener_S

    Function jc:RawKeyEventListener_S()
        If jinst = Null Then
            jinst = New RawKeyEventListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

