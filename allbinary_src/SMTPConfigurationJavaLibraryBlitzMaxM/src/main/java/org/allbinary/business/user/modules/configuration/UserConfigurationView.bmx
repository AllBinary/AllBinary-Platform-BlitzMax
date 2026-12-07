' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.configuration
' juses DomNodeInterface UserConfigurationInterface UserConfiguration NodeList DomSearchHelper UserEmailConfigurationData Node UserEmailConfigurationView UserEmailConfigurationInterface EntryData TimeCreatedView TimeLastModifiedView Exception UserConfigurationData Document

Type UserConfigurationView Extends JObject Implements DomNodeInterface
    Field userConfigurationInterface_UserConfigurationView_t:UserConfigurationInterface
    

    Method jinit_UserConfigurationView:UserConfigurationView(node_l:Node)
        Self.userConfigurationInterface_UserConfigurationView_t = jcast_UserConfigurationView_userconfigurationinterface(New UserConfiguration.jinit_UserConfiguration())
        Local childNodeList:NodeList = node_l.getChildNodes()
        Local emailConfigurationNode:Node = DomSearchHelper_S.getNode(UserEmailConfigurationData_S.jc().NAME, childNodeList)
        Local userEmailConfigurationView_l:UserEmailConfigurationView = New UserEmailConfigurationView.jinit_UserEmailConfigurationView(emailConfigurationNode)
        Local userEmailConfigurationInterface_l:UserEmailConfigurationInterface = UserEmailConfigurationInterface(userEmailConfigurationView_l.getEmailConfigurationInterface())
        Self.userConfigurationInterface_UserConfigurationView_t.setUserEmailConfigurationInterface(userEmailConfigurationInterface_l)
        Local timeCreatedNode:Node = DomSearchHelper_S.getNode(EntryData_S.getInstance().TIMECREATED, childNodeList)
        Local timeCreatedView_l:TimeCreatedView = New TimeCreatedView.jinit_TimeCreatedView(timeCreatedNode)
        Self.userConfigurationInterface_UserConfigurationView_t.setTimeCreated(timeCreatedView_l.getTimeCreated())
        Local timeLastModifiedNode:Node = DomSearchHelper_S.getNode(EntryData_S.getInstance().LASTMODIFIED, childNodeList)
        Local timeLastModifiedView_l:TimeLastModifiedView = New TimeLastModifiedView.jinit_TimeLastModifiedView(timeLastModifiedNode)
        Self.userConfigurationInterface_UserConfigurationView_t.setTimeLastModified(timeLastModifiedView_l.getTimeLastModified())
        Return Self
    End Method
    

    Method jinit_UserConfigurationView:UserConfigurationView(userConfigurationInterface_l:UserConfigurationInterface)
        Self.userConfigurationInterface_UserConfigurationView_t = userConfigurationInterface_l
        Return Self
    End Method
    

    Method getUserConfigurationInterface:UserConfigurationInterface()
        Return Self.userConfigurationInterface_UserConfigurationView_t
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = document_l.createElement(UserConfigurationData_S.jc().NAME)
        Local userEmailConfigurationView_l:UserEmailConfigurationView = New UserEmailConfigurationView.jinit_UserEmailConfigurationView(Self.userConfigurationInterface_UserConfigurationView_t.getUserEmailConfigurationInterface())
        node_l.appendChild(userEmailConfigurationView_l.toXmlNode(document_l))
        Local timeCreatedView_l:TimeCreatedView = New TimeCreatedView.jinit_TimeCreatedView(Self.userConfigurationInterface_UserConfigurationView_t.getTimeCreated())
        node_l.appendChild(timeCreatedView_l.toXmlNode(document_l))
        Local timeLastModifiedView_l:TimeLastModifiedView = New TimeLastModifiedView.jinit_TimeLastModifiedView(Self.userConfigurationInterface_UserConfigurationView_t.getTimeLastModified())
        node_l.appendChild(timeLastModifiedView_l.toXmlNode(document_l))
        Return node_l
    End Method
End Type

Type UserConfigurationView_S
    Global jinst:UserConfigurationView_S

    Function jc:UserConfigurationView_S()
        If jinst = Null Then
            jinst = New UserConfigurationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_UserConfigurationView_userconfigurationinterface:UserConfigurationInterface(o:Object)
    Return UserConfigurationInterface(o)
End Function

