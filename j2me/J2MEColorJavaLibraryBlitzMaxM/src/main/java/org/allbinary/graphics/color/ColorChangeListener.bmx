' Generated Code Do Not Modify
' package org.allbinary.graphics.color
' juses EventListenerInterface

Interface ColorChangeListener Extends EventListenerInterface
End Interface

Type ColorChangeListener_S
    Global jinst:ColorChangeListener_S

    Function jc:ColorChangeListener_S()
        If jinst = Null Then
            jinst = New ColorChangeListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

