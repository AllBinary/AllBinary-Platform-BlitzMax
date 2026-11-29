' Generated Code Do Not Modify
' package org.allbinary.thread
' juses ABRunnable

Type NullABRunnable Extends ABRunnable

    Method jinit_NullABRunnable:NullABRunnable()
        Self.jinit_ABRunnable()
        Return Self
    End Method
    

    Method isRunning:Int()
        Return False
    End Method
End Type

Type NullABRunnable_S
    Global jinst:NullABRunnable_S
    Field instance:NullABRunnable

    Function jc:NullABRunnable_S()
        If jinst = Null Then
            jinst = New NullABRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New NullABRunnable.jinit_NullABRunnable()
    End Method
    

    Function getInstance:NullABRunnable()
        Return NullABRunnable_S.jc().instance
    End Function
End Type

