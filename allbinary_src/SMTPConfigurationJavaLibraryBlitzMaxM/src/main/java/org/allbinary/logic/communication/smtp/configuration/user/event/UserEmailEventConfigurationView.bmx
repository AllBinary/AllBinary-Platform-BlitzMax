' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.configuration.user.event
' juses DomNodeInterface UserEmailEventConfigurationInterface NodeList StdUtil HashMap DomNodeHelper UserEmailEventConfigurationData UserEmailEventConfiguration Node Exception UserEmailEventConfigurationMapping ModDomHelper Document

Type UserEmailEventConfigurationView Extends JObject Implements DomNodeInterface
    Field userEmailEventConfigurationInterface_UserEmailEventConfigurationView_t:UserEmailEventConfigurationInterface
    

    Method jinit_UserEmailEventConfigurationView:UserEmailEventConfigurationView(node_l:Node)
        Local childNodeList:NodeList = node_l.getChildNodes()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        Local name:String = DomNodeHelper_S.getTextNodeValue(UserEmailEventConfigurationData_S.jc().NAME, childNodeList)
        hashMap_l.put(UserEmailEventConfigurationData_S.jc().NAME, name)
        Local eventListenerClassPath:String = DomNodeHelper_S.getTextNodeValue(UserEmailEventConfigurationData_S.jc().LISTENER_CLASSPATH, childNodeList)
        hashMap_l.put(UserEmailEventConfigurationData_S.jc().LISTENER_CLASSPATH, eventListenerClassPath)
        Self.setUserEmailEventConfigurationInterface(jcast_UserEmailEventConfigurationView_useremaileventconfigurationinterface(New UserEmailEventConfiguration.jinit_UserEmailEventConfiguration(hashMap_l)))
        Return Self
    End Method
    

    Method jinit_UserEmailEventConfigurationView:UserEmailEventConfigurationView(userEmailEventConfigurationInterface_l:UserEmailEventConfigurationInterface)
        Self.setUserEmailEventConfigurationInterface(userEmailEventConfigurationInterface_l)
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local userEmailEventConfigurationMapping_l:UserEmailEventConfigurationMapping = New UserEmailEventConfigurationMapping.jinit_UserEmailEventConfigurationMapping(Self.getUserEmailEventConfigurationInterface())
        Local hashMap_l:HashMap = userEmailEventConfigurationMapping_l.toHashMap()
        Local node_l:Node = ModDomHelper_S.createNameValueNodes(document_l, UserEmailEventConfigurationData_S.jc().NAME, hashMap_l)
        Return node_l
    End Method
    

    Method getUserEmailEventConfigurationInterface:UserEmailEventConfigurationInterface()
        Return Self.userEmailEventConfigurationInterface_UserEmailEventConfigurationView_t
    End Method
    

    Method setUserEmailEventConfigurationInterface(userEmailEventConfigurationInterface_l:UserEmailEventConfigurationInterface)
        Self.userEmailEventConfigurationInterface_UserEmailEventConfigurationView_t = userEmailEventConfigurationInterface_l
    End Method
End Type

Type UserEmailEventConfigurationView_S
    Global jinst:UserEmailEventConfigurationView_S

    Function jc:UserEmailEventConfigurationView_S()
        If jinst = Null Then
            jinst = New UserEmailEventConfigurationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_UserEmailEventConfigurationView_useremaileventconfigurationinterface:UserEmailEventConfigurationInterface(o:Object)
    Return UserEmailEventConfigurationInterface(o)
End Function

