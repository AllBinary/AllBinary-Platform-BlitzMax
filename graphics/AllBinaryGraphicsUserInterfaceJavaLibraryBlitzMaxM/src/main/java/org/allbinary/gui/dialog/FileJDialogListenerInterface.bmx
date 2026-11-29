' Generated Code Do Not Modify
' package org.allbinary.gui.dialog
' juses File

Interface FileJDialogListenerInterface
    Method onFiles(files:File[])
End Interface

Type FileJDialogListenerInterface_S
    Global jinst:FileJDialogListenerInterface_S

    Function jc:FileJDialogListenerInterface_S()
        If jinst = Null Then
            jinst = New FileJDialogListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

