' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.tools.event
' juses EventObject MyGraphicItemEventSource MutableTreeNode

Type MyGraphicItemEvent Extends EventObject
    

    Method jinit_MyGraphicItemEvent:MyGraphicItemEvent(source:Object)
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
        Local myEventSource:MyGraphicItemEventSource = MyGraphicItemEventSource(Self.getSource())
        Return myEventSource.getCommand()
    End Method
    

    Method getTreeNode:MutableTreeNode()
        Local myEventSource:MyGraphicItemEventSource = MyGraphicItemEventSource(Self.getSource())
        Return myEventSource.getTreeNode()
    End Method
    

    Method getAngle:Double()
        Local myEventSource:MyGraphicItemEventSource = MyGraphicItemEventSource(Self.getSource())
        Return myEventSource.getAngle()
    End Method
End Type

Type MyGraphicItemEvent_S
    Global jinst:MyGraphicItemEvent_S

    Function jc:MyGraphicItemEvent_S()
        If jinst = Null Then
            jinst = New MyGraphicItemEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

