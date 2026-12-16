' Generated Code Do Not Modify
' package org.allbinary.midlet
' juses Runnable LogUtil CommonStrings AllBinaryMidlet Processor NullCanvas Exception

Type ExitRunnable Extends JObject Implements Runnable
    Field logUtil_t:LogUtil
    Field commonStrings_ExitRunnable_t:CommonStrings
    Field midlet_ExitRunnable:AllBinaryMidlet
    Field processor_ExitRunnable_t:Processor
    Field isProgress_ExitRunnable:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ExitRunnable()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_ExitRunnable_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_ExitRunnable:ExitRunnable(midlet:AllBinaryMidlet, processor_l:Processor, isProgress:Int)
        Self.jfields_ExitRunnable()
        Self.midlet_ExitRunnable = midlet
        Self.isProgress_ExitRunnable = isProgress
        Self.processor_ExitRunnable_t = processor_l
        Return Self
    End Method
    

    Method run()
        Try
            Self.logUtil_t.putF(Self.commonStrings_ExitRunnable_t.START_RUNNABLE, Self, Self.commonStrings_ExitRunnable_t.RUN)
            Self.midlet_ExitRunnable.destroyAppInRunnable(False, Self.isProgress_ExitRunnable)
            Self.midlet_ExitRunnable.setDisplay(NullCanvas_S.jc().NULL_CANVAS)
            Self.midlet_ExitRunnable.notifyDestroyed()
            Self.logUtil_t.putF(Self.commonStrings_ExitRunnable_t.END_RUNNABLE, Self, Self.commonStrings_ExitRunnable_t.RUN)
            Self.processor_ExitRunnable_t.process()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_ExitRunnable_t.EXCEPTION_t, Self, Self.commonStrings_ExitRunnable_t.RUN, e)
            Try
                Self.processor_ExitRunnable_t.process()
            Catch e2:Exception
                Self.logUtil_t.put(Self.commonStrings_ExitRunnable_t.EXCEPTION_t, Self, Self.commonStrings_ExitRunnable_t.RUN, e)
            End Try
        End Try
    End Method
End Type

Type ExitRunnable_S
    Global jinst:ExitRunnable_S

    Function jc:ExitRunnable_S()
        If jinst = Null Then
            jinst = New ExitRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

