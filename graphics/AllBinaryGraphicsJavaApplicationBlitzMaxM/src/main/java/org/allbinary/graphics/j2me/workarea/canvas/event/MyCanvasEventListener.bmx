' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.canvas.event
' juses MyCanvasEvent Exception

Interface MyCanvasEventListener
    Method delete_(evt:MyCanvasEvent)
    Method duplicate(evt:MyCanvasEvent)
    Method select_(evt:MyCanvasEvent)
    Method rotate(evt:MyCanvasEvent)
    Method explode(evt:MyCanvasEvent)
    Method autoExplode(evt:MyCanvasEvent)
    Method center(evt:MyCanvasEvent)
End Interface

Type MyCanvasEventListener_S
    Global jinst:MyCanvasEventListener_S

    Function jc:MyCanvasEventListener_S()
        If jinst = Null Then
            jinst = New MyCanvasEventListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

