' Generated Code Do Not Modify
' package org.allbinary.graphics.displayable
' juses Command CommandListener

Interface DisplayableInterface
    Method addCommand(cmd:Command)
    Method getHeight:Int()
    Method getWidth:Int()
    Method removeCommand(cmd:Command)
    Method setCommandListener(l:CommandListener)
End Interface

Type DisplayableInterface_S
    Global jinst:DisplayableInterface_S

    Function jc:DisplayableInterface_S()
        If jinst = Null Then
            jinst = New DisplayableInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

