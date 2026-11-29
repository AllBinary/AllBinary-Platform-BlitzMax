' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition.processors.input
' juses ProfileActionScriptInputInterface DomSearchHelper KeyboardActionScriptInputData MouseActionScriptInputData Exception MouseActionScriptInput KeyboardActionScriptInput Node

Type ProfileActionScriptInputFactory Extends JObject
    

    Method jinit_ProfileActionScriptInputFactory:ProfileActionScriptInputFactory()
        Return Self
    End Method
End Type

Type ProfileActionScriptInputFactory_S
    Global jinst:ProfileActionScriptInputFactory_S

    Function jc:ProfileActionScriptInputFactory_S()
        If jinst = Null Then
            jinst = New ProfileActionScriptInputFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:ProfileActionScriptInputInterface(node_l:Node)
        Local profileActionScriptInputInterface_l:ProfileActionScriptInputInterface = Null
        If DomSearchHelper_S.getNodeNoThrow(KeyboardActionScriptInputData_S.jc().NAME, node_l.getChildNodes()) <> Null Then
            profileActionScriptInputInterface_l = New KeyboardActionScriptInput.jinit_KeyboardActionScriptInput(node_l)
        ElseIf DomSearchHelper_S.getNodeNoThrow(MouseActionScriptInputData_S.jc().NAME, node_l.getChildNodes()) <> Null Then
            profileActionScriptInputInterface_l = New MouseActionScriptInput.jinit_MouseActionScriptInput(node_l)
        Else
            Throw New Exception.jinit_Exception("No Such ActionScript Input")
        End If
        Return profileActionScriptInputInterface_l
    End Function
End Type

