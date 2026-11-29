' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition.processors
' juses ProfileActionScriptItem ProfileActionScriptProcessorInterface Node Exception ProfileActionScriptConditionInterface JTreeInterfaceFactory ActionEvent GenericProfileActionScriptProcessorData Document

Type BasicProfileActionScriptProcessor Extends ProfileActionScriptItem Implements ProfileActionScriptProcessorInterface
    

    Method jinit_BasicProfileActionScriptProcessor:BasicProfileActionScriptProcessor(label:String, node_l:Node)
        Self.jinit_ProfileActionScriptItem(label, node_l)
        Return Self
    End Method
    

    Method jinit_BasicProfileActionScriptProcessor:BasicProfileActionScriptProcessor(label:String)
        Self.jinit_ProfileActionScriptItem(label)
        Return Self
    End Method
    

    Method actionPerformed(actionEvent_l:ActionEvent)
        Super.actionPerformed(actionEvent_l)
        If actionEvent_l.getActionCommand().compareTo(ProfileActionScriptItem_S.jc().DELETE_) = 0 Then
            If (ProfileActionScriptConditionInterface(Self.getParent()) <> Null) Then
                Local profileActionScriptConditionInterface_l:ProfileActionScriptConditionInterface = ProfileActionScriptConditionInterface(Self.getParent())
                profileActionScriptConditionInterface_l.removeProcessor(ProfileActionScriptProcessorInterface(Self))
                JTreeInterfaceFactory_S.getInstance().getJTreeInterface().updateJTree()
            End If
        End If
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = document_l.createElement(GenericProfileActionScriptProcessorData_S.jc().NAME)
        Return node_l
    End Method
End Type

Type BasicProfileActionScriptProcessor_S
    Global jinst:BasicProfileActionScriptProcessor_S

    Function jc:BasicProfileActionScriptProcessor_S()
        If jinst = Null Then
            jinst = New BasicProfileActionScriptProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

