' Generated Code Do Not Modify
' package org.allbinary.animation
' juses BasicEventHandler

Type AnimationEventHandler Extends BasicEventHandler
    

    Method jinit_AnimationEventHandler:AnimationEventHandler()
        Self.jinit_BasicEventHandler()
        Return Self
    End Method
End Type

Type AnimationEventHandler_S
    Global jinst:AnimationEventHandler_S
    Field eventHandler:AnimationEventHandler

    Function jc:AnimationEventHandler_S()
        If jinst = Null Then
            jinst = New AnimationEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.eventHandler = New AnimationEventHandler.jinit_AnimationEventHandler()
    End Method
    

    Function getInstance:AnimationEventHandler()
        Return AnimationEventHandler_S.jc().eventHandler
    End Function
End Type

