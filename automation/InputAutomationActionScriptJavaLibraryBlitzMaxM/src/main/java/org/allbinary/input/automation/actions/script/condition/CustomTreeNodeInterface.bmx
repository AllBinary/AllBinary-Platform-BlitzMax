' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition
' juses MutableTreeNode JPopupMenu

Interface CustomTreeNodeInterface Extends MutableTreeNode
    Method getJPopupMenu:JPopupMenu()
End Interface

Type CustomTreeNodeInterface_S
    Global jinst:CustomTreeNodeInterface_S

    Function jc:CustomTreeNodeInterface_S()
        If jinst = Null Then
            jinst = New CustomTreeNodeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

