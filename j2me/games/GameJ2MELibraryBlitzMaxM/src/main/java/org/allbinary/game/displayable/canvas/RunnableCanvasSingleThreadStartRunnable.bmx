' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses GameRunnable LogUtil RunnableCanvas CommonStrings Exception

Type RunnableCanvasSingleThreadStartRunnable Extends GameRunnable
    Field logUtil_t:LogUtil
    Field runnableCanvas_RunnableCanvasSingleThreadStartRunnable_t:RunnableCanvas

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RunnableCanvasSingleThreadStartRunnable()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_RunnableCanvasSingleThreadStartRunnable:RunnableCanvasSingleThreadStartRunnable(demoCanvas:RunnableCanvas)
        Self.jinit_GameRunnable()
        Self.jfields_RunnableCanvasSingleThreadStartRunnable()
        Self.runnableCanvas_RunnableCanvasSingleThreadStartRunnable_t = demoCanvas
        Return Self
    End Method
    

    Method run()
        Try
            Self.runnableCanvas_RunnableCanvasSingleThreadStartRunnable_t.run()
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.RUN, e)
        End Try
    End Method
    

    Method processLoopSleep()
        Self.runnableCanvas_RunnableCanvasSingleThreadStartRunnable_t.processLoopSleep()
    End Method
End Type

Type RunnableCanvasSingleThreadStartRunnable_S
    Global jinst:RunnableCanvasSingleThreadStartRunnable_S

    Function jc:RunnableCanvasSingleThreadStartRunnable_S()
        If jinst = Null Then
            jinst = New RunnableCanvasSingleThreadStartRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

