' Generated Code Do Not Modify
' package org.allbinary.midlet
' juses AllBinaryMidlet LogUtil AbeClientInformationInterface ClientInformationFactory MidletExitProcessorFactory Processor PrimaryThreadPool ThreadPool ExitRunnable Runnable Exception

Type ProgressMidlet Extends AllBinaryMidlet
    ' logUtil hides the field of AllBinaryMidlet
    Field logUtil_t:LogUtil
    Field abeClientInformation:AbeClientInformationInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ProgressMidlet()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ProgressMidlet:ProgressMidlet(clientInformationFactory_l:ClientInformationFactory)
        Self.jinit_AllBinaryMidlet()
        Self.jfields_ProgressMidlet()
        Self.preInit()
        Self.abeClientInformation = clientInformationFactory_l.getInstance()
        Return Self
    End Method
    

    Method preInit()
    End Method
    

    Method exitProgress(isProgress:Int)
        Local processor_l:Processor = MidletExitProcessorFactory_S.getInstance().getExitInstance(Self)
        Try
            Local primaryThreadPool_l:ThreadPool = PrimaryThreadPool_S.getInstance()
            Local runnable_l:Runnable = New ExitRunnable.jinit_ExitRunnable(Self, processor_l, isProgress)
            primaryThreadPool_l.runTask(runnable_l)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, "exit", e)
            Try
                processor_l.process()
            Catch e2:Exception
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, "exit", e)
            End Try
        End Try
    End Method
End Type

Type ProgressMidlet_S
    Global jinst:ProgressMidlet_S

    Function jc:ProgressMidlet_S()
        If jinst = Null Then
            jinst = New ProgressMidlet_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

