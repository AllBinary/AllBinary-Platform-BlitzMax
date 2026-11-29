' Generated Code Do Not Modify
' package org.allbinary.thread
' juses ThreadPool

Type SoundThreadPool Extends JObject

    Method jinit_SoundThreadPool:SoundThreadPool()
        Return Self
    End Method
End Type

Type SoundThreadPool_S
    Global jinst:SoundThreadPool_S
    Field instance:ThreadPool

    Function jc:SoundThreadPool_S()
        If jinst = Null Then
            jinst = New SoundThreadPool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ThreadPool.jinit_ThreadPool("Sound", 1, ThreadPool_S.jc().NORMAL_PRIORITY)
    End Method
    

    Function getInstance:ThreadPool()
        Return SoundThreadPool_S.jc().instance
    End Function
End Type

