' Generated Code Do Not Modify
' package org.allbinary.business.context.configuration
' juses DomNodeInterface ContextConfigurationInterface NodeList ContextConfiguration DomSearchHelper EmailServerConfigurationData Node EmailServerConfigurationView EmailServerConfigurationInterface Exception ContextConfigurationData Document

Type ContextConfigurationView Extends JObject Implements DomNodeInterface
    Field contextConfigurationInterface_ContextConfigurationView_t:ContextConfigurationInterface
    

    Method jinit_ContextConfigurationView:ContextConfigurationView(node_l:Node)
        Local childNodeList:NodeList = node_l.getChildNodes()
        Self.contextConfigurationInterface_ContextConfigurationView_t = New ContextConfiguration.jinit_ContextConfiguration()
        Local emailConfigurationNode:Node = DomSearchHelper_S.getNode(EmailServerConfigurationData_S.jc().NAME, childNodeList)
        Local emailServerConfigurationView_l:EmailServerConfigurationView = New EmailServerConfigurationView.jinit_EmailServerConfigurationView(emailConfigurationNode)
        Self.contextConfigurationInterface_ContextConfigurationView_t.setEmailServerConfigurationInterface(EmailServerConfigurationInterface(emailServerConfigurationView_l.getEmailConfigurationInterface()))
        Return Self
    End Method
    

    Method jinit_ContextConfigurationView:ContextConfigurationView(contextConfigurationInterface_l:ContextConfigurationInterface)
        Self.contextConfigurationInterface_ContextConfigurationView_t = contextConfigurationInterface_l
        Return Self
    End Method
    

    Method getContextConfigurationInterface:ContextConfigurationInterface()
        Return Self.contextConfigurationInterface_ContextConfigurationView_t
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = document_l.createElement(ContextConfigurationData_S.getInstance().NAME)
        Local emailServerConfigurationView_l:EmailServerConfigurationView = New EmailServerConfigurationView.jinit_EmailServerConfigurationView(Self.getContextConfigurationInterface().getEmailServerConfigurationInterface())
        node_l.appendChild(emailServerConfigurationView_l.toXmlNode(document_l))
        Return node_l
    End Method
End Type

Type ContextConfigurationView_S
    Global jinst:ContextConfigurationView_S

    Function jc:ContextConfigurationView_S()
        If jinst = Null Then
            jinst = New ContextConfigurationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

