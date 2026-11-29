' Generated Code Do Not Modify
' package org.allbinary.layer.event
' juses LayerManagerEventListenerInterface AllBinaryEventObject LayerManagerEvent Exception

Type LayerManagerEventListener Extends JObject Implements LayerManagerEventListenerInterface

    Method jinit_LayerManagerEventListener:LayerManagerEventListener()
        Return Self
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
    End Method
    

    Method onCreateLayerManagerEvent(layerManagerEvent_l:LayerManagerEvent)
    End Method
    

    Method onDeleteLayerManagerEvent(layerManagerEvent_l:LayerManagerEvent)
    End Method
End Type

Type LayerManagerEventListener_S
    Global jinst:LayerManagerEventListener_S

    Function jc:LayerManagerEventListener_S()
        If jinst = Null Then
            jinst = New LayerManagerEventListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

