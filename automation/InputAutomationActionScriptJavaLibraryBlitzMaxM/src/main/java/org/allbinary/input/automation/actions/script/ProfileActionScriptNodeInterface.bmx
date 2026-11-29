' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script
' juses DomNodeInterface MutableTreeNode

Interface ProfileActionScriptNodeInterface Extends DomNodeInterface, MutableTreeNode
    Method addCondition(profileActionConditionInterface:ProfileActionScriptNodeInterface)
    Method removeCondition(profileActionConditionInterface:ProfileActionScriptNodeInterface)
End Interface

Type ProfileActionScriptNodeInterface_S
    Global jinst:ProfileActionScriptNodeInterface_S

    Function jc:ProfileActionScriptNodeInterface_S()
        If jinst = Null Then
            jinst = New ProfileActionScriptNodeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

