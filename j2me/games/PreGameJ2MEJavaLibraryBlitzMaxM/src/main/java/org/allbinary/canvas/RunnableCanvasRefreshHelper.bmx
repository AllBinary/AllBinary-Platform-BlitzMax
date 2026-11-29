' Generated Code Do Not Modify
' package org.allbinary.canvas
' juses Processor MyCanvas

Type RunnableCanvasRefreshHelper Extends Processor
    Field runnableCanvas_RunnableCanvasRefreshHelper:MyCanvas
    

    Method jinit_RunnableCanvasRefreshHelper:RunnableCanvasRefreshHelper(runnableCanvas:MyCanvas)
        Self.jinit_Processor()
        Self.runnableCanvas_RunnableCanvasRefreshHelper = runnableCanvas
        Return Self
    End Method
    

    Method process()
        Self.runnableCanvas_RunnableCanvasRefreshHelper.repaint()
    End Method
End Type

Type RunnableCanvasRefreshHelper_S
    Global jinst:RunnableCanvasRefreshHelper_S

    Function jc:RunnableCanvasRefreshHelper_S()
        If jinst = Null Then
            jinst = New RunnableCanvasRefreshHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

