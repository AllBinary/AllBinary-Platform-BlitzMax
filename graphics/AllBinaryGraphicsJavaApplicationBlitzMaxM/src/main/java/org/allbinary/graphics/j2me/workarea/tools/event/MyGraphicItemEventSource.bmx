' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.tools.event
' juses MutableTreeNode

Type MyGraphicItemEventSource Extends JObject
    Field command_MyGraphicItemEventSource:String
    Field treeNode_MyGraphicItemEventSource:MutableTreeNode
    Field angle_MyGraphicItemEventSource:Double

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MyGraphicItemEventSource()
        Self.angle_MyGraphicItemEventSource = 0.0:Double
    End Method
    

    Method jinit_MyGraphicItemEventSource:MyGraphicItemEventSource(command:String, treeNode:MutableTreeNode)
        Self.jfields_MyGraphicItemEventSource()
        Self.command_MyGraphicItemEventSource = command
        Self.treeNode_MyGraphicItemEventSource = treeNode
        Return Self
    End Method
    

    Method jinit_MyGraphicItemEventSource:MyGraphicItemEventSource(command:String, angle:Double, treeNode:MutableTreeNode)
        Self.jfields_MyGraphicItemEventSource()
        Self.command_MyGraphicItemEventSource = command
        Self.treeNode_MyGraphicItemEventSource = treeNode
        Self.setAngle(angle)
        Return Self
    End Method
    

    Method getCommand:String()
        Return Self.command_MyGraphicItemEventSource
    End Method
    

    Method getTreeNode:MutableTreeNode()
        Return Self.treeNode_MyGraphicItemEventSource
    End Method
    

    Method getAngle:Double()
        Return Self.angle_MyGraphicItemEventSource
    End Method
    

    Method setAngle(angle:Double)
        Self.angle_MyGraphicItemEventSource = angle
    End Method
End Type

Type MyGraphicItemEventSource_S
    Global jinst:MyGraphicItemEventSource_S

    Function jc:MyGraphicItemEventSource_S()
        If jinst = Null Then
            jinst = New MyGraphicItemEventSource_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

