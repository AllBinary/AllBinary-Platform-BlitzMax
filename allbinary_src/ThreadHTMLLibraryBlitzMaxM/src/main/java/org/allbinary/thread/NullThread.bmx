' Generated Code Do Not Modify
' package org.allbinary.thread
' juses Thread NullRunnable StringUtil

Type NullThread Extends JObject

    Method jinit_NullThread:NullThread()
        Return Self
    End Method
End Type

Type NullThread_S
    Global jinst:NullThread_S
    Field NULL_THREAD:Thread

    Function jc:NullThread_S()
        If jinst = Null Then
            jinst = New NullThread_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_THREAD = New Thread.jinit_Thread(NullRunnable_S.getInstance(), StringUtil_S.getInstance().EMPTY_STRING)
    End Method
End Type

