' Generated Code Do Not Modify
' package org.allbinary.layer.event
' juses EventListenerInterface LayerManagerEvent Exception

Interface LayerManagerEventListenerInterface Extends EventListenerInterface
    Method onCreateLayerManagerEvent(layerManagerEvent_l:LayerManagerEvent)
    Method onDeleteLayerManagerEvent(layerManagerEvent_l:LayerManagerEvent)
End Interface

Type LayerManagerEventListenerInterface_S
    Global jinst:LayerManagerEventListenerInterface_S

    Function jc:LayerManagerEventListenerInterface_S()
        If jinst = Null Then
            jinst = New LayerManagerEventListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

