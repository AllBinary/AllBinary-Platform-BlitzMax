' Generated Code Do Not Modify
' package org.allbinary.logic.util.event
' juses EventListenerInterface AllBinaryEventObject

Type NullEventListener Extends JObject Implements EventListenerInterface

    Method jinit_NullEventListener:NullEventListener()
        Return Self
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
    End Method
End Type

Type NullEventListener_S
    Global jinst:NullEventListener_S
    Field NULL_EVENT_LISTENER:NullEventListener

    Function jc:NullEventListener_S()
        If jinst = Null Then
            jinst = New NullEventListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_EVENT_LISTENER = New NullEventListener.jinit_NullEventListener()
    End Method
End Type

