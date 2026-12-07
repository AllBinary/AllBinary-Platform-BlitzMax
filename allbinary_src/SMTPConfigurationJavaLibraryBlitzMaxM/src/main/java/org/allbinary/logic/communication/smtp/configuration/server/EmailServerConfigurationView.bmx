' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.configuration.server
' juses DomNodeInterface EmailServerConfigurationInterface NodeList DomNodeHelper EmailServerConfigurationData EmailServerConfiguration Node Exception EmailServerConfigurationMapping HashMap ModDomHelper Document

Type EmailServerConfigurationView Extends JObject Implements DomNodeInterface
    Field emailServerConfigurationInterface_EmailServerConfigurationView_t:EmailServerConfigurationInterface
    

    Method jinit_EmailServerConfigurationView:EmailServerConfigurationView(node_l:Node)
        Local childNodeList:NodeList = node_l.getChildNodes()
        Local server:String = DomNodeHelper_S.getTextNodeValue(EmailServerConfigurationData_S.jc().SERVER, childNodeList)
        Local accountName:String = DomNodeHelper_S.getTextNodeValue(EmailServerConfigurationData_S.jc().ACCOUNT, childNodeList)
        Local password:String = DomNodeHelper_S.getTextNodeValue(EmailServerConfigurationData_S.jc().PASSWORD, childNodeList)
        Self.emailServerConfigurationInterface_EmailServerConfigurationView_t = jcast_EmailServerConfigurationView_emailserverconfigurationinterface(New EmailServerConfiguration.jinit_EmailServerConfiguration(accountName, password, server))
        Return Self
    End Method
    

    Method jinit_EmailServerConfigurationView:EmailServerConfigurationView(emailServerConfigurationInterface_l:EmailServerConfigurationInterface)
        Self.emailServerConfigurationInterface_EmailServerConfigurationView_t = emailServerConfigurationInterface_l
        Return Self
    End Method
    

    Method getEmailConfigurationInterface:EmailServerConfigurationInterface()
        Return Self.emailServerConfigurationInterface_EmailServerConfigurationView_t
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local emailConfigurationMapping:EmailServerConfigurationMapping = New EmailServerConfigurationMapping.jinit_EmailServerConfigurationMapping(Self.emailServerConfigurationInterface_EmailServerConfigurationView_t)
        Local hashMap_l:HashMap = emailConfigurationMapping.toHashMap()
        Local node_l:Node = ModDomHelper_S.createNodeWithValueNodes(document_l, EmailServerConfigurationData_S.jc().NAME, hashMap_l)
        Return node_l
    End Method
End Type

Type EmailServerConfigurationView_S
    Global jinst:EmailServerConfigurationView_S

    Function jc:EmailServerConfigurationView_S()
        If jinst = Null Then
            jinst = New EmailServerConfigurationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_EmailServerConfigurationView_emailserverconfigurationinterface:EmailServerConfigurationInterface(o:Object)
    Return EmailServerConfigurationInterface(o)
End Function

