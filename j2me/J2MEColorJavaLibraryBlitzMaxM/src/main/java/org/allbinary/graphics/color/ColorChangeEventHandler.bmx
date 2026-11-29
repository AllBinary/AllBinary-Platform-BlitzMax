' Generated Code Do Not Modify
' package org.allbinary.graphics.color
' juses BasicEventHandler

Type ColorChangeEventHandler Extends BasicEventHandler
    

    Method jinit_ColorChangeEventHandler:ColorChangeEventHandler()
        Self.jinit_BasicEventHandler()
        Return Self
    End Method
End Type

Type ColorChangeEventHandler_S
    Global jinst:ColorChangeEventHandler_S
    Field eventHandler:ColorChangeEventHandler

    Function jc:ColorChangeEventHandler_S()
        If jinst = Null Then
            jinst = New ColorChangeEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.eventHandler = New ColorChangeEventHandler.jinit_ColorChangeEventHandler()
    End Method
    

    Function getInstance:ColorChangeEventHandler()
        Return ColorChangeEventHandler_S.jc().eventHandler
    End Function
End Type

