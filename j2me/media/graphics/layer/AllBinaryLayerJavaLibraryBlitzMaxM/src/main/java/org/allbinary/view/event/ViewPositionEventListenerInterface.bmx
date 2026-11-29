' Generated Code Do Not Modify
' package org.allbinary.view.event
' juses EventListenerInterface ViewPositionEvent Exception

Interface ViewPositionEventListenerInterface Extends EventListenerInterface
    Method onChangeEvent(layerManagerEvent:ViewPositionEvent)
End Interface

Type ViewPositionEventListenerInterface_S
    Global jinst:ViewPositionEventListenerInterface_S

    Function jc:ViewPositionEventListenerInterface_S()
        If jinst = Null Then
            jinst = New ViewPositionEventListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

