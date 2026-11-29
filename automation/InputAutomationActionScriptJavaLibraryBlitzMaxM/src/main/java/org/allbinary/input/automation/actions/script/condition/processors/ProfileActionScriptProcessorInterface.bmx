' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition.processors
' juses CustomTreeNodeInterface DomNodeInterface MutableTreeNode ProfileActionScriptItemInterface

Interface ProfileActionScriptProcessorInterface Extends CustomTreeNodeInterface, DomNodeInterface, MutableTreeNode, ProfileActionScriptItemInterface
End Interface

Type ProfileActionScriptProcessorInterface_S
    Global jinst:ProfileActionScriptProcessorInterface_S

    Function jc:ProfileActionScriptProcessorInterface_S()
        If jinst = Null Then
            jinst = New ProfileActionScriptProcessorInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

