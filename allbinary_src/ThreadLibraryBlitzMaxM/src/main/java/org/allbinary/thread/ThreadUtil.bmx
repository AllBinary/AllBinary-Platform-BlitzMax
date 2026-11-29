' Generated Code Do Not Modify
' package org.allbinary.thread
' juses LogUtil Thread Exception

Type ThreadUtil Extends JObject
    Field logUtil_t:LogUtil
    Field JOIN_f:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ThreadUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.JOIN_f = "join"
    End Method

    Method jinit_ThreadUtil:ThreadUtil()
        Self.jfields_ThreadUtil()
        Return Self
    End Method
    

    Method isRunning:Int(thread_l:Thread)
        If (thread_l <> Null) And thread_l.isAlive() Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method join(thread_l:Thread)
        If ThreadUtil_S.getInstance().isRunning(thread_l) Then
            Self.logUtil_t.putF("Waiting for Thread To Join/End", Self, Self.JOIN_f)
            thread_l.join()
        End If
    End Method
End Type

Type ThreadUtil_S
    Global jinst:ThreadUtil_S
    Field instance:ThreadUtil

    Function jc:ThreadUtil_S()
        If jinst = Null Then
            jinst = New ThreadUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ThreadUtil.jinit_ThreadUtil()
    End Method
    

    Function getInstance:ThreadUtil()
        Return ThreadUtil_S.jc().instance
    End Function
End Type

