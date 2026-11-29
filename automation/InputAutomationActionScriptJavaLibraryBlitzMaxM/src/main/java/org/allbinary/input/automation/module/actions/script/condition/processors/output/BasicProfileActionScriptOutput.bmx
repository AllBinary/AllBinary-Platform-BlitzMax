' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.actions.script.condition.processors.output
' juses BasicProfileActionScriptProcessor ProfileActionScriptOutputInterface Node Exception GenericProfileActionScriptOutputData Document

Type BasicProfileActionScriptOutput Extends BasicProfileActionScriptProcessor Implements ProfileActionScriptOutputInterface
    

    Method jinit_BasicProfileActionScriptOutput:BasicProfileActionScriptOutput(label:String, node_l:Node)
        Self.jinit_BasicProfileActionScriptProcessor(label, node_l)
        Return Self
    End Method
    

    Method jinit_BasicProfileActionScriptOutput:BasicProfileActionScriptOutput(label:String)
        Self.jinit_BasicProfileActionScriptProcessor(label)
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = document_l.createElement(GenericProfileActionScriptOutputData_S.jc().NAME)
        Return node_l
    End Method
End Type

Type BasicProfileActionScriptOutput_S
    Global jinst:BasicProfileActionScriptOutput_S

    Function jc:BasicProfileActionScriptOutput_S()
        If jinst = Null Then
            jinst = New BasicProfileActionScriptOutput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

