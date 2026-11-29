' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses

Interface ResizableListenerInterface
    Method onResizable(isResizable:Int)
End Interface

Type ResizableListenerInterface_S
    Global jinst:ResizableListenerInterface_S

    Function jc:ResizableListenerInterface_S()
        If jinst = Null Then
            jinst = New ResizableListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

