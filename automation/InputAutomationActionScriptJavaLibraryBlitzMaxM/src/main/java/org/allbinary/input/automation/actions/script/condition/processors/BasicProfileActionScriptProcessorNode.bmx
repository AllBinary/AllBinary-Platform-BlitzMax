' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition.processors
' juses DomSearchHelper GenericProfileActionScriptProcessorData Node Exception Document

Type BasicProfileActionScriptProcessorNode Extends JObject
    

    Method jinit_BasicProfileActionScriptProcessorNode:BasicProfileActionScriptProcessorNode(node_l:Node)
        Local actionNode:Node = DomSearchHelper_S.getNode(GenericProfileActionScriptProcessorData_S.jc().NAME, node_l.getChildNodes())
        Return Self
    End Method
    

    Method jinit_BasicProfileActionScriptProcessorNode:BasicProfileActionScriptProcessorNode()
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = document_l.createElement(GenericProfileActionScriptProcessorData_S.jc().NAME)
        Return node_l
    End Method
End Type

Type BasicProfileActionScriptProcessorNode_S
    Global jinst:BasicProfileActionScriptProcessorNode_S

    Function jc:BasicProfileActionScriptProcessorNode_S()
        If jinst = Null Then
            jinst = New BasicProfileActionScriptProcessorNode_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

