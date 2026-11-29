' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script
' juses JTree

Interface JTreeInterface
    Method updateJTree()
    Method getActionScriptJTree:JTree()
End Interface

Type JTreeInterface_S
    Global jinst:JTreeInterface_S

    Function jc:JTreeInterface_S()
        If jinst = Null Then
            jinst = New JTreeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

