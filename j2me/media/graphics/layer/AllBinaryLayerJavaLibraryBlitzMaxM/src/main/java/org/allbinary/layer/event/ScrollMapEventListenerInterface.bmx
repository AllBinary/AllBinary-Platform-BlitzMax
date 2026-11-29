' Generated Code Do Not Modify
' package org.allbinary.layer.event
' juses EventListenerInterface ScrollMapEvent Exception

Interface ScrollMapEventListenerInterface Extends EventListenerInterface
    Method onMoveEvent(layerManagerEvent:ScrollMapEvent)
End Interface

Type ScrollMapEventListenerInterface_S
    Global jinst:ScrollMapEventListenerInterface_S

    Function jc:ScrollMapEventListenerInterface_S()
        If jinst = Null Then
            jinst = New ScrollMapEventListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

