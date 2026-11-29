' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses ResizableListenerInterface Exception

Type ResizableListenerHandler Extends JObject

    Method jinit_ResizableListenerHandler:ResizableListenerHandler()
        Return Self
    End Method
    

    Method setListener(resizableListenerInterface_l:ResizableListenerInterface)
    End Method
    

    Method fire(isFullScreen:Int)
    End Method
    

    Method fireEvent(value:Int)
    End Method
End Type

Type ResizableListenerHandler_S
    Global jinst:ResizableListenerHandler_S
    Field instance:ResizableListenerHandler

    Function jc:ResizableListenerHandler_S()
        If jinst = Null Then
            jinst = New ResizableListenerHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ResizableListenerHandler.jinit_ResizableListenerHandler()
    End Method
    

    Function getInstance:ResizableListenerHandler()
        Return ResizableListenerHandler_S.jc().instance
    End Function
End Type

