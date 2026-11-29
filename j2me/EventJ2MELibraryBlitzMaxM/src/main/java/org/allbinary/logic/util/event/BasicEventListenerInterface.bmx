' Generated Code Do Not Modify
' package org.allbinary.logic.util.event
' juses EventListenerInterface

Interface BasicEventListenerInterface Extends EventListenerInterface
End Interface

Type BasicEventListenerInterface_S
    Global jinst:BasicEventListenerInterface_S

    Function jc:BasicEventListenerInterface_S()
        If jinst = Null Then
            jinst = New BasicEventListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

