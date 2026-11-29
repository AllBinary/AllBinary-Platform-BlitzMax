' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses GameInputStrings Canvas

Type InputProcessor Extends JObject
    Field gameInputStrings_t:GameInputStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputProcessor()
        Self.gameInputStrings_t = GameInputStrings_S.getInstance()
    End Method

    Method jinit_InputProcessor:InputProcessor()
        Self.jfields_InputProcessor()
        Return Self
    End Method
    

    Method keyPressedByDevice(keyCode:Int, deviceId:Int)
    End Method
    

    Method keyReleasedByDevice(canvas_l:Canvas, keyCode:Int, deviceId:Int)
    End Method
End Type

Type InputProcessor_S
    Global jinst:InputProcessor_S

    Function jc:InputProcessor_S()
        If jinst = Null Then
            jinst = New InputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

