' Generated Code Do Not Modify
' package org.allbinary.thread
' juses ARunnable

Type NullRunnable Extends ARunnable
    

    Method jinit_NullRunnable:NullRunnable()
        Self.jinit_ARunnable()
        Return Self
    End Method
End Type

Type NullRunnable_S
    Global jinst:NullRunnable_S
    Field instance:NullRunnable

    Function jc:NullRunnable_S()
        If jinst = Null Then
            jinst = New NullRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New NullRunnable.jinit_NullRunnable()
    End Method
    

    Function getInstance:NullRunnable()
        Return NullRunnable_S.jc().instance
    End Function
End Type

