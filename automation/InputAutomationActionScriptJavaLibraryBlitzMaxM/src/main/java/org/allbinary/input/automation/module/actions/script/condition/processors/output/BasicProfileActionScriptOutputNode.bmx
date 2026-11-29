' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.actions.script.condition.processors.output
' juses DomSearchHelper GenericProfileActionScriptOutputData Node Exception Document

Type BasicProfileActionScriptOutputNode Extends JObject
    

    Method jinit_BasicProfileActionScriptOutputNode:BasicProfileActionScriptOutputNode(node_l:Node)
        Local actionNode:Node = DomSearchHelper_S.getNode(GenericProfileActionScriptOutputData_S.jc().NAME, node_l.getChildNodes())
        Return Self
    End Method
    

    Method jinit_BasicProfileActionScriptOutputNode:BasicProfileActionScriptOutputNode()
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = document_l.createElement(GenericProfileActionScriptOutputData_S.jc().NAME)
        Return node_l
    End Method
End Type

Type BasicProfileActionScriptOutputNode_S
    Global jinst:BasicProfileActionScriptOutputNode_S

    Function jc:BasicProfileActionScriptOutputNode_S()
        If jinst = Null Then
            jinst = New BasicProfileActionScriptOutputNode_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

