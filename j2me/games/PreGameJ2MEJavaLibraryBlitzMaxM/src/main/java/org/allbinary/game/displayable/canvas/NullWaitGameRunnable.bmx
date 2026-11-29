' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses GameRunnable

Type NullWaitGameRunnable Extends GameRunnable

    Method jinit_NullWaitGameRunnable:NullWaitGameRunnable()
        Self.jinit_GameRunnable()
        Return Self
    End Method
End Type

Type NullWaitGameRunnable_S
    Global jinst:NullWaitGameRunnable_S
    Field instance:GameRunnable

    Function jc:NullWaitGameRunnable_S()
        If jinst = Null Then
            jinst = New NullWaitGameRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New NullWaitGameRunnable.jinit_NullWaitGameRunnable()
    End Method
    

    Function getInstance:GameRunnable()
        Return NullWaitGameRunnable_S.jc().instance
    End Function
End Type

