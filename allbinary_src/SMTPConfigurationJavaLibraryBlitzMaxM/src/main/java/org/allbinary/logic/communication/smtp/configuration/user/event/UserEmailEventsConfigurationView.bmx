' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.configuration.user.event
' juses DomNodeInterface LogUtil CommonStrings UserEmailEventsConfigurationInterface UserEmailEventsConfiguration NodeList DomSearchHelper UserEmailEventConfigurationData BasicArrayList Node UserEmailEventConfigurationView Exception UserEmailEventsConfigurationMapping UserEmailEventsConfigurationData HashMap Set LogConfigTypes LogConfigTypeFactory UserEmailEventConfigurationInterface Document

Type UserEmailEventsConfigurationView Extends JObject Implements DomNodeInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field userEmailEventsConfigurationInterface_UserEmailEventsConfigurationView_t:UserEmailEventsConfigurationInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UserEmailEventsConfigurationView()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_UserEmailEventsConfigurationView:UserEmailEventsConfigurationView(node_l:Node)
        Self.jfields_UserEmailEventsConfigurationView()
        Self.userEmailEventsConfigurationInterface_UserEmailEventsConfigurationView_t = jcast_UserEmailEventsConfigurationView_useremaileventsconfigurationinterface(New UserEmailEventsConfiguration.jinit_UserEmailEventsConfiguration())
        Local childNodeList:NodeList = node_l.getChildNodes()
        Local emailEventConfigurationNodeVector:BasicArrayList = DomSearchHelper_S.getAllNodesNoThrow(UserEmailEventConfigurationData_S.jc().NAME, childNodeList)
        Local size:Int = emailEventConfigurationNodeVector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local userEmailConfigurationNode:Node = Node(emailEventConfigurationNodeVector.get(index))
            Local userEmailEventConfigurationView_l:UserEmailEventConfigurationView = New UserEmailEventConfigurationView.jinit_UserEmailEventConfigurationView(userEmailConfigurationNode)
            Self.userEmailEventsConfigurationInterface_UserEmailEventsConfigurationView_t.addUserEmailEventConfiguration(userEmailEventConfigurationView_l.getUserEmailEventConfigurationInterface())
                index :+ 1
            Wend
        End If
        Return Self
    End Method
    

    Method jinit_UserEmailEventsConfigurationView:UserEmailEventsConfigurationView(userEmailEventsConfigurationInterface_l:UserEmailEventsConfigurationInterface)
        Self.jfields_UserEmailEventsConfigurationView()
        Self.userEmailEventsConfigurationInterface_UserEmailEventsConfigurationView_t = userEmailEventsConfigurationInterface_l
        Return Self
    End Method
    

    Method getUserEmailEventsConfigurationInterface:UserEmailEventsConfigurationInterface()
        Return Self.userEmailEventsConfigurationInterface_UserEmailEventsConfigurationView_t
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local userEmailConfigurationMapping:UserEmailEventsConfigurationMapping = New UserEmailEventsConfigurationMapping.jinit_UserEmailEventsConfigurationMapping(Self.userEmailEventsConfigurationInterface_UserEmailEventsConfigurationView_t)
        Local node_l:Node = document_l.createElement(UserEmailEventsConfigurationData_S.jc().NAME)
        Local emailEventHashMap:HashMap = Self.getUserEmailEventsConfigurationInterface().getEventConfigurationHashMap()
        Local set_l:Set = emailEventHashMap.keySet()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
            Self.logUtil_t.putF("Number Of Email Events Specified in file: " + String(set_l.size()), Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Local eventNameArray:Object[] = set_l.toArray()
        Local size:Int = eventNameArray.Length
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local eventName:String = String(eventNameArray[index])
            Local userEmailEventsConfigurationInterface_l:UserEmailEventConfigurationInterface = UserEmailEventConfigurationInterface(emailEventHashMap.get(eventName))
            Local userEmailEventConfigurationView_l:UserEmailEventConfigurationView = New UserEmailEventConfigurationView.jinit_UserEmailEventConfigurationView(userEmailEventsConfigurationInterface_l)
            node_l.appendChild(userEmailEventConfigurationView_l.toXmlNode(document_l))
                index :+ 1
            Wend
        End If
        Return node_l
    End Method
End Type

Type UserEmailEventsConfigurationView_S
    Global jinst:UserEmailEventsConfigurationView_S

    Function jc:UserEmailEventsConfigurationView_S()
        If jinst = Null Then
            jinst = New UserEmailEventsConfigurationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_UserEmailEventsConfigurationView_useremaileventsconfigurationinterface:UserEmailEventsConfigurationInterface(o:Object)
    Return UserEmailEventsConfigurationInterface(o)
End Function

