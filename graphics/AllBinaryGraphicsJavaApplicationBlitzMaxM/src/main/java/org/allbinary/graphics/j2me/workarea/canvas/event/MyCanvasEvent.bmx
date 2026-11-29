' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.canvas.event
' juses EventObject MyCanvasEventSource MutableTreeNode

Type MyCanvasEvent Extends EventObject
    

    Method jinit_MyCanvasEvent:MyCanvasEvent(source:Object)
        Self.jinit_EventObject(source)
        Return Self
    End Method
    

    Method getSource:Object()
        Return Super.getSource()
    End Method
    

    Method toString:String()
        Return Super.toString()
    End Method
    

    Method getCommand:String()
        Local myEventSource:MyCanvasEventSource = MyCanvasEventSource(Self.getSource())
        Return myEventSource.getCommand()
    End Method
    

    Method getTreeNode:MutableTreeNode()
        Local myEventSource:MyCanvasEventSource = MyCanvasEventSource(Self.getSource())
        Return myEventSource.getTreeNode()
    End Method
    

    Method getAngle:Double()
        Local myEventSource:MyCanvasEventSource = MyCanvasEventSource(Self.getSource())
        Return myEventSource.getAngle()
    End Method
End Type

Type MyCanvasEvent_S
    Global jinst:MyCanvasEvent_S

    Function jc:MyCanvasEvent_S()
        If jinst = Null Then
            jinst = New MyCanvasEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

