' Generated Code Do Not Modify
' package org.allbinary.logic.util.event.handler
' juses EventListenerInterface BasicArrayList AllBinaryEventObject Exception

Interface BasicEventHandlerInterface
    Method addListenerInterface(eventListenerInterface_l:EventListenerInterface)
    Method addListeners(basicArrayList_l:BasicArrayList)
    Method fireEvent(eventObject:AllBinaryEventObject)
    Method removeAllListeners()
    Method removeListener(eventListenerInterface_l:EventListenerInterface)
End Interface

Type BasicEventHandlerInterface_S
    Global jinst:BasicEventHandlerInterface_S

    Function jc:BasicEventHandlerInterface_S()
        If jinst = Null Then
            jinst = New BasicEventHandlerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

