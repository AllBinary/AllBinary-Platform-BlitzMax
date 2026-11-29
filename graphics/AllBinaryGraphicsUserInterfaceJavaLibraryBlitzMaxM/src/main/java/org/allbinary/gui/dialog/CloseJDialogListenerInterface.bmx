' Generated Code Do Not Modify
' package org.allbinary.gui.dialog
' juses

Interface CloseJDialogListenerInterface
    Method onClose()
End Interface

Type CloseJDialogListenerInterface_S
    Global jinst:CloseJDialogListenerInterface_S

    Function jc:CloseJDialogListenerInterface_S()
        If jinst = Null Then
            jinst = New CloseJDialogListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

