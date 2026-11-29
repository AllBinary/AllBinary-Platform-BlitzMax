' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
' juses DefaultMutableTreeNode ProfileActionScriptNodeInterface LogUtil CommonStrings GenericProfileActionJPanel BasicArrayList BasicArrayListD DomSearchHelper GenericProfileActionData Node Exception NodeList ProfileActionScriptConditionFactory StdUtil HashMap ProfileActionScriptConditionInterface Document

Type GenericProfileActionScript Extends DefaultMutableTreeNode Implements ProfileActionScriptNodeInterface
    Field logUtil_t:LogUtil
    Field commonStrings_GenericProfileActionScript_t:CommonStrings
    Field genericProfileActionJPanel_GenericProfileActionScript_t:GenericProfileActionJPanel
    Field profileActionConditionInterfaceVector_GenericProfileActionScript:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GenericProfileActionScript()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_GenericProfileActionScript_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_GenericProfileActionScript:GenericProfileActionScript(genericProfileActionJPanel_l:GenericProfileActionJPanel, node_l:Node)
        Self.jinit_DefaultMutableTreeNode(GenericProfileActionScript_S.jc().NAME)
        Self.jfields_GenericProfileActionScript()
        Self.genericProfileActionJPanel_GenericProfileActionScript_t = genericProfileActionJPanel_l
        Self.setProfileActionConditionInterfaceVector(New BasicArrayListD.jinit_BasicArrayListD())
        Local actionScriptNode:Node = DomSearchHelper_S.getNode(GenericProfileActionData_S.jc().SCRIPT, node_l.getChildNodes())
        If actionScriptNode <> Null Then
            Local nodeList_l:NodeList = actionScriptNode.getChildNodes()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < nodeList_l.getLength()
                Local actionConditionNode:Node = nodeList_l.item(index)
                If actionConditionNode.getNodeType() = Node_S.jc().ELEMENT_NODE Then
                    Self.addCondition(ProfileActionScriptConditionFactory_S.getInstance(actionConditionNode))
                End If
                    index :+ 1
                Wend
            End If
        Else
            Throw New Exception.jinit_Exception("Profile Action Script Node Null")
        End If
        Return Self
    End Method
    

    Method jinit_GenericProfileActionScript:GenericProfileActionScript(genericProfileActionJPanel_l:GenericProfileActionJPanel)
        Self.jinit_DefaultMutableTreeNode()
        Self.jfields_GenericProfileActionScript()
        Self.genericProfileActionJPanel_GenericProfileActionScript_t = genericProfileActionJPanel_l
        Self.setProfileActionConditionInterfaceVector(New BasicArrayListD.jinit_BasicArrayListD())
        Return Self
    End Method
    

    Method addCondition(profileActionScriptNodeInterface_l:ProfileActionScriptNodeInterface)
        Self.logUtil_t.putF(Self.commonStrings_GenericProfileActionScript_t.START, Self, "addCondition")
        Self.getProfileActionConditionInterfaceVector().add(profileActionScriptNodeInterface_l)
        Self.add(profileActionScriptNodeInterface_l)
    End Method
    

    Method removeCondition(profileActionScriptNodeInterface_l:ProfileActionScriptNodeInterface)
        Self.logUtil_t.putF(Self.commonStrings_GenericProfileActionScript_t.START, Self, "removeCondition")
        Self.getProfileActionConditionInterfaceVector().remove(profileActionScriptNodeInterface_l)
        Self.remove(profileActionScriptNodeInterface_l)
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        Self.logUtil_t.putF("HashMap: " + hashMap_l.toString(), Self, "toHashMap()")
        Return hashMap_l
    End Method
    

    Method getProfileActionConditionInterfaceVector:BasicArrayList()
        Return Self.profileActionConditionInterfaceVector_GenericProfileActionScript
    End Method
    

    Method setProfileActionConditionInterfaceVector(profileActionConditionInterfaceVector:BasicArrayList)
        Self.profileActionConditionInterfaceVector_GenericProfileActionScript = profileActionConditionInterfaceVector
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = document_l.createElement(GenericProfileActionData_S.jc().SCRIPT)
        Local vector:BasicArrayList = Self.getProfileActionConditionInterfaceVector()
        Local size:Int = vector.size()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local profileActionConditionInterface:ProfileActionScriptConditionInterface = ProfileActionScriptConditionInterface(vector.get(index))
            node_l.appendChild(profileActionConditionInterface.toXmlNode(document_l))
                index :+ 1
            Wend
        End If
        Return node_l
    End Method
End Type

Type GenericProfileActionScript_S
    Global jinst:GenericProfileActionScript_S
    Field NAME:String

    Function jc:GenericProfileActionScript_S()
        If jinst = Null Then
            jinst = New GenericProfileActionScript_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "Root"
    End Method
End Type

