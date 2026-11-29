' Generated Code Do Not Modify
' package org.allbinary.input
' juses

Type TouchJ2ME Extends JObject
    

    Method jinit_TouchJ2ME:TouchJ2ME()
        Return Self
    End Method
    

    Method pointerDragged(x:Int, y:Int)
    End Method
    

    Method pointerPressed(x:Int, y:Int)
    End Method
    

    Method pointerReleased(x:Int, y:Int)
    End Method
End Type

Type TouchJ2ME_S
    Global jinst:TouchJ2ME_S

    Function jc:TouchJ2ME_S()
        If jinst = Null Then
            jinst = New TouchJ2ME_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

