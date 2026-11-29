' Generated Code Do Not Modify
' package org.allbinary.logic.util.event
' juses AllBinaryEventObject

Interface EventListenerInterface
    Method onEvent(eventObject:AllBinaryEventObject)
End Interface

Type EventListenerInterface_S
    Global jinst:EventListenerInterface_S

    Function jc:EventListenerInterface_S()
        If jinst = Null Then
            jinst = New EventListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

