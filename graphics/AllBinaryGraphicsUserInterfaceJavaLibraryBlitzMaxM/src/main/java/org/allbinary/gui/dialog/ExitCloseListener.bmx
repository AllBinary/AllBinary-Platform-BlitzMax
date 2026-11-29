' Generated Code Do Not Modify
' package org.allbinary.gui.dialog
' juses CloseJDialogListenerInterface JSystem

Type ExitCloseListener Extends JObject Implements CloseJDialogListenerInterface
    

    Method jinit_ExitCloseListener:ExitCloseListener()
        Return Self
    End Method
    

    Method onClose()
        JSystem_S.exit_(-1)
    End Method
End Type

Type ExitCloseListener_S
    Global jinst:ExitCloseListener_S

    Function jc:ExitCloseListener_S()
        If jinst = Null Then
            jinst = New ExitCloseListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

