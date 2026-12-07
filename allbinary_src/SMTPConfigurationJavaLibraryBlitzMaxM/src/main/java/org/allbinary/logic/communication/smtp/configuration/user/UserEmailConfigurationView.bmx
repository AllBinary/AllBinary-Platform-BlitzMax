' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.configuration.user
' juses DomNodeInterface LogUtil CommonStrings UserEmailConfigurationInterface LogConfigTypes LogConfigTypeFactory UserEmailConfiguration NodeList DomSearchHelper UserEmailEventsConfigurationData Node UserEmailEventsConfigurationView Exception UserEmailConfigurationMapping HashMap ModDomHelper UserEmailConfigurationData UserEmailEventsConfigurationInterface Document

Type UserEmailConfigurationView Extends JObject Implements DomNodeInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field userEmailConfigurationInterface_UserEmailConfigurationView_t:UserEmailConfigurationInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UserEmailConfigurationView()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_UserEmailConfigurationView:UserEmailConfigurationView(node_l:Node)
        Self.jfields_UserEmailConfigurationView()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
            Self.logUtil_t.putF(Self.commonStrings_t.CONSTRUCTOR, Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Self.userEmailConfigurationInterface_UserEmailConfigurationView_t = jcast_UserEmailConfigurationView_useremailconfigurationinterface(New UserEmailConfiguration.jinit_UserEmailConfiguration())
        Local childNodeList:NodeList = node_l.getChildNodes()
        Local userEmailEventsConfigurationNode:Node = DomSearchHelper_S.getNodeNoThrow(UserEmailEventsConfigurationData_S.jc().NAME, childNodeList)
        Local userEmailEventsConfigurationView_l:UserEmailEventsConfigurationView = New UserEmailEventsConfigurationView.jinit_UserEmailEventsConfigurationView(userEmailEventsConfigurationNode)
        Self.userEmailConfigurationInterface_UserEmailConfigurationView_t.setUserEmailEventsConfigurationInterface(userEmailEventsConfigurationView_l.getUserEmailEventsConfigurationInterface())
        Return Self
    End Method
    

    Method jinit_UserEmailConfigurationView:UserEmailConfigurationView(userEmailConfigurationInterface_l:UserEmailConfigurationInterface)
        Self.jfields_UserEmailConfigurationView()
        Self.userEmailConfigurationInterface_UserEmailConfigurationView_t = userEmailConfigurationInterface_l
        Return Self
    End Method
    

    Method getEmailConfigurationInterface:UserEmailConfigurationInterface()
        Return Self.userEmailConfigurationInterface_UserEmailConfigurationView_t
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local emailConfigurationMapping:UserEmailConfigurationMapping = New UserEmailConfigurationMapping.jinit_UserEmailConfigurationMapping(Self.userEmailConfigurationInterface_UserEmailConfigurationView_t)
        Local hashMap_l:HashMap = emailConfigurationMapping.toHashMap()
        Local node_l:Node = ModDomHelper_S.createNameValueNodes(document_l, UserEmailConfigurationData_S.jc().NAME, hashMap_l)
        Local userEmailConfigurationInterface_l:UserEmailConfigurationInterface = Self.getEmailConfigurationInterface()
        Local userEmailEventsConfigurationInterface_l:UserEmailEventsConfigurationInterface = userEmailConfigurationInterface_l.getUserEmailEventsConfigurationInterface()
        Local userEmailEventsConfigurationView_l:UserEmailEventsConfigurationView = New UserEmailEventsConfigurationView.jinit_UserEmailEventsConfigurationView(userEmailEventsConfigurationInterface_l)
        node_l.appendChild(userEmailEventsConfigurationView_l.toXmlNode(document_l))
        Return node_l
    End Method
End Type

Type UserEmailConfigurationView_S
    Global jinst:UserEmailConfigurationView_S

    Function jc:UserEmailConfigurationView_S()
        If jinst = Null Then
            jinst = New UserEmailConfigurationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_UserEmailConfigurationView_useremailconfigurationinterface:UserEmailConfigurationInterface(o:Object)
    Return UserEmailConfigurationInterface(o)
End Function

