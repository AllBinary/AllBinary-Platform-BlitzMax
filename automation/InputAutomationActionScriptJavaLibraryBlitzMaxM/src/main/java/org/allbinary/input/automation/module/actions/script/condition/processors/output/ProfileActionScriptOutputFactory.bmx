' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.actions.script.condition.processors.output
' juses ProfileActionScriptOutputInterface DomSearchHelper ImageActionScriptOutputData Exception ImageActionScriptOutput Node

Type ProfileActionScriptOutputFactory Extends JObject
    

    Method jinit_ProfileActionScriptOutputFactory:ProfileActionScriptOutputFactory()
        Return Self
    End Method
End Type

Type ProfileActionScriptOutputFactory_S
    Global jinst:ProfileActionScriptOutputFactory_S

    Function jc:ProfileActionScriptOutputFactory_S()
        If jinst = Null Then
            jinst = New ProfileActionScriptOutputFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:ProfileActionScriptOutputInterface(node_l:Node)
        Local profileActionScriptOutputInterface_l:ProfileActionScriptOutputInterface = Null
        If DomSearchHelper_S.getNodeNoThrow(ImageActionScriptOutputData_S.jc().NAME, node_l.getChildNodes()) <> Null Then
            profileActionScriptOutputInterface_l = New ImageActionScriptOutput.jinit_ImageActionScriptOutput(node_l)
        Else
            Throw New Exception.jinit_Exception("No Such ActionScript Output")
        End If
        Return profileActionScriptOutputInterface_l
    End Function
End Type

