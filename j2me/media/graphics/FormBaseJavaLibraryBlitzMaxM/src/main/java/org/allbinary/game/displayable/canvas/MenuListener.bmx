' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses GameKeyEventSourceInterface Exception

Interface MenuListener Extends GameKeyEventSourceInterface
    Method open()
    Method close()
End Interface

Type MenuListener_S
    Global jinst:MenuListener_S

    Function jc:MenuListener_S()
        If jinst = Null Then
            jinst = New MenuListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

