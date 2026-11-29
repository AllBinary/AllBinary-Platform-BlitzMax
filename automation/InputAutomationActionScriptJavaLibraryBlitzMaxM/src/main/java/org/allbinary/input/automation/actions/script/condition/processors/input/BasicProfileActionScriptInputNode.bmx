' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition.processors.input
' juses DomSearchHelper GenericProfileActionScriptInputData Node Exception Document

Type BasicProfileActionScriptInputNode Extends JObject
    

    Method jinit_BasicProfileActionScriptInputNode:BasicProfileActionScriptInputNode(node_l:Node)
        Local actionNode:Node = DomSearchHelper_S.getNode(GenericProfileActionScriptInputData_S.jc().NAME, node_l.getChildNodes())
        Return Self
    End Method
    

    Method jinit_BasicProfileActionScriptInputNode:BasicProfileActionScriptInputNode()
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = document_l.createElement(GenericProfileActionScriptInputData_S.jc().NAME)
        Return node_l
    End Method
End Type

Type BasicProfileActionScriptInputNode_S
    Global jinst:BasicProfileActionScriptInputNode_S

    Function jc:BasicProfileActionScriptInputNode_S()
        If jinst = Null Then
            jinst = New BasicProfileActionScriptInputNode_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

