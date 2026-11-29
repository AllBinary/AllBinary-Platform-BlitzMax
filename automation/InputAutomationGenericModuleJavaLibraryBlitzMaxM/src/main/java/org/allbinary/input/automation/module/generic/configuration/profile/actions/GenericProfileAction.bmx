' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic.configuration.profile.actions
' juses DomNodeInterface LogUtil GenericProfileActionScript GenericProfileActionJPanel DomSearchHelper GenericProfileActionData Node Exception DomNodeHelper StdUtil HashMap ModDomHelper Document

Type GenericProfileAction Extends JObject Implements DomNodeInterface
    Field logUtil_t:LogUtil
    Field name_GenericProfileAction:String
    Field genericProfileActionScript_GenericProfileAction_t:GenericProfileActionScript
    Field genericProfileActionJPanel_GenericProfileAction_t:GenericProfileActionJPanel

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GenericProfileAction()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_GenericProfileAction:GenericProfileAction(genericProfileActionJPanel_l:GenericProfileActionJPanel, node_l:Node)
        Self.jfields_GenericProfileAction()
        Local actionNameNode:Node = DomSearchHelper_S.getNode(GenericProfileActionData_S.jc().NAME, node_l.getChildNodes())
        If actionNameNode <> Null Then
            Self.name_GenericProfileAction = DomNodeHelper_S.getTextNodeValue(actionNameNode)
        Else
            Throw New Exception.jinit_Exception("Profile Action Name Node Null")
        End If
        Self.setGenericProfileActionScript(New GenericProfileActionScript.jinit_GenericProfileActionScript(Self.genericProfileActionJPanel_GenericProfileAction_t, node_l))
        Return Self
    End Method
    

    Method jinit_GenericProfileAction:GenericProfileAction(name:String)
        Self.jfields_GenericProfileAction()
        Self.name_GenericProfileAction = name
        Self.setGenericProfileActionScript(New GenericProfileActionScript.jinit_GenericProfileActionScript(Self.genericProfileActionJPanel_GenericProfileAction_t))
        Return Self
    End Method
    

    Method getName:String()
        Return Self.name_GenericProfileAction
    End Method
    

    Method setName(name:String)
        Self.name_GenericProfileAction = name
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(GenericProfileActionData_S.jc().NAME, Self.name_GenericProfileAction)
        Self.logUtil_t.putF("HashMap: " + hashMap_l.toString(), Self, "toHashMap()")
        Return hashMap_l
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = ModDomHelper_S.createNodeWithValueNodes(document_l, GenericProfileActionData_S.jc().NAME, Self.toHashMap())
        node_l.appendChild(Self.getGenericProfileActionScript().toXmlNode(document_l))
        Return node_l
    End Method
    

    Method getGenericProfileActionScript:GenericProfileActionScript()
        Return Self.genericProfileActionScript_GenericProfileAction_t
    End Method
    

    Method setGenericProfileActionScript(genericProfileActionScript_l:GenericProfileActionScript)
        Self.genericProfileActionScript_GenericProfileAction_t = genericProfileActionScript_l
    End Method
End Type

Type GenericProfileAction_S
    Global jinst:GenericProfileAction_S

    Function jc:GenericProfileAction_S()
        If jinst = Null Then
            jinst = New GenericProfileAction_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

