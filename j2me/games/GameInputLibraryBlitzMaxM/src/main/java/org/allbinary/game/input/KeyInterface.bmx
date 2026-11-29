' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses

Interface KeyInterface
    Method keyPressed(keyCode:Int)
    Method keyReleased(keyCode:Int)
    Method keyPressedByDevice(keyCode:Int, deviceId:Int)
    Method keyReleasedByDevice(keyCode:Int, deviceId:Int)
End Interface

Type KeyInterface_S
    Global jinst:KeyInterface_S

    Function jc:KeyInterface_S()
        If jinst = Null Then
            jinst = New KeyInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

