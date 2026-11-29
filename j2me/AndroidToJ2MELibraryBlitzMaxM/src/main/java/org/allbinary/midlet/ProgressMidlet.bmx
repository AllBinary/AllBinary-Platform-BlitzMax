' Generated Code Do Not Modify
' package org.allbinary.midlet
' juses AllBinaryMidlet AbeClientInformationInterface Globals TsUtil StringUtil ClientInformationFactory MidletExitProcessorFactory Processor PrimaryThreadPool ThreadPool ExitRunnable Runnable Exception

Type ProgressMidlet Extends AllBinaryMidlet
    Field abeClientInformation:AbeClientInformationInterface
    

    Method jinit_ProgressMidlet:ProgressMidlet(clientInformationFactory_l:ClientInformationFactory)
        Self.jinit_AllBinaryMidlet()
        Globals_S.getInstance().init(TsUtil_S.getInstance().getClassClassLoader(Self), StringUtil_S.getInstance().EMPTY_STRING)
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
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "exit", e)
            Try
                processor_l.process()
            Catch e2:Exception
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "exit", e)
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

