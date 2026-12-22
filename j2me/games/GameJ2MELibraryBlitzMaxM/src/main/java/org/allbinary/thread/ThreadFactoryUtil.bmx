' Generated Code Do Not Modify
' package org.allbinary.thread
' juses LogUtil Thread GameCanvasRunnableInterface ABRunnable CommonStrings J2MEUtil DemoCanvas AllBinaryGameCanvas PreLogUtil StringMaker StringUtil PrimaryThreadPool ThreadPool RunnableCanvasSingleThreadStartRunnable RunnableCanvas Runnable

Type ThreadFactoryUtil Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ThreadFactoryUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_ThreadFactoryUtil:ThreadFactoryUtil()
        Self.jfields_ThreadFactoryUtil()
        Return Self
    End Method
    

    Method getInstanceGameCanvasRunnable:Thread(runnable_l:GameCanvasRunnableInterface)
        Return Self.getInstanceType(runnable_l, runnable_l.getType())
    End Method
    

    Method getInstanceForRunnable:Thread(runnable_l:ABRunnable)
        Return Self.getInstanceType(runnable_l, runnable_l.getType())
    End Method
    

    Method getInstanceType:Thread(runnable_l:Runnable, type_:Int)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        If J2MEUtil_S.isHTML() Then
            If (type_ = DemoCanvas_S.jc().TYPE_) Or (type_ = AllBinaryGameCanvas_S.jc().TYPE_) Then
                Local demoGameSingleThreadStartRunnable:RunnableCanvasSingleThreadStartRunnable = New RunnableCanvasSingleThreadStartRunnable.jinit_RunnableCanvasSingleThreadStartRunnable(jcast_ThreadFactoryUtil_runnablecanvas(runnable_l))
                PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append("Using Pseudo Thread for DemoCanvas/AllBinaryGameCanvas under PlayN/HTML5: ").append(StringUtil_S.getInstance().toString(runnable_l)).toString(), Self, commonStrings_l.CONSTRUCTOR_t)
                Local primaryThreadPool_l:ThreadPool = PrimaryThreadPool_S.getInstance()
                primaryThreadPool_l.runTask(demoGameSingleThreadStartRunnable)
            Else
                PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append("Using Pseudo Thread for Runnable under PlayN/HTML5: ").append(StringUtil_S.getInstance().toString(runnable_l)).toString(), Self, commonStrings_l.CONSTRUCTOR_t)
                Local primaryThreadPool_l:ThreadPool = PrimaryThreadPool_S.getInstance()
                primaryThreadPool_l.runTask(runnable_l)
            End If
        End If
        Local thread_l:Thread = New Thread.jinit_Thread(runnable_l, runnable_l.toString())
        Self.logUtil_t.putF(thread_l.toString(), Self, commonStrings_l.CONSTRUCTOR_t)
        Return thread_l
    End Method
    

    Method start(thread_l:Thread)
        thread_l.start()
    End Method
End Type

Type ThreadFactoryUtil_S
    Global jinst:ThreadFactoryUtil_S
    Field instance:ThreadFactoryUtil

    Function jc:ThreadFactoryUtil_S()
        If jinst = Null Then
            jinst = New ThreadFactoryUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ThreadFactoryUtil.jinit_ThreadFactoryUtil()
    End Method
    

    Function getInstance:ThreadFactoryUtil()
        Return ThreadFactoryUtil_S.jc().instance
    End Function
End Type

Function jcast_ThreadFactoryUtil_runnablecanvas:RunnableCanvas(o:Object)
    Return RunnableCanvas(o)
End Function

