' Generated Code Do Not Modify
' package org.allbinary.logic.util.event.handler
' juses BasicEventHandlerInterface

Interface BasicCompositeEventHandlerInterface
    Method getEventHandler:BasicEventHandlerInterface()
    Method setEventHandler(basicEventHandlerInterface_l:BasicEventHandlerInterface)
End Interface

Type BasicCompositeEventHandlerInterface_S
    Global jinst:BasicCompositeEventHandlerInterface_S

    Function jc:BasicCompositeEventHandlerInterface_S()
        If jinst = Null Then
            jinst = New BasicCompositeEventHandlerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

