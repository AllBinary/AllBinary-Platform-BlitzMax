' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.canvas.event
' juses MutableTreeNode

Type MyCanvasEventSource Extends JObject
    Field command_MyCanvasEventSource:String
    Field treeNode_MyCanvasEventSource:MutableTreeNode
    Field angle_MyCanvasEventSource:Double

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MyCanvasEventSource()
        Self.angle_MyCanvasEventSource = 0.0:Double
    End Method
    

    Method jinit_MyCanvasEventSource:MyCanvasEventSource(command:String, treeNode:MutableTreeNode)
        Self.jfields_MyCanvasEventSource()
        Self.command_MyCanvasEventSource = command
        Self.treeNode_MyCanvasEventSource = treeNode
        Return Self
    End Method
    

    Method jinit_MyCanvasEventSource:MyCanvasEventSource(command:String, angle:Double, treeNode:MutableTreeNode)
        Self.jfields_MyCanvasEventSource()
        Self.command_MyCanvasEventSource = command
        Self.treeNode_MyCanvasEventSource = treeNode
        Self.setAngle(angle)
        Return Self
    End Method
    

    Method getCommand:String()
        Return Self.command_MyCanvasEventSource
    End Method
    

    Method getTreeNode:MutableTreeNode()
        Return Self.treeNode_MyCanvasEventSource
    End Method
    

    Method getAngle:Double()
        Return Self.angle_MyCanvasEventSource
    End Method
    

    Method setAngle(angle:Double)
        Self.angle_MyCanvasEventSource = angle
    End Method
End Type

Type MyCanvasEventSource_S
    Global jinst:MyCanvasEventSource_S

    Function jc:MyCanvasEventSource_S()
        If jinst = Null Then
            jinst = New MyCanvasEventSource_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

