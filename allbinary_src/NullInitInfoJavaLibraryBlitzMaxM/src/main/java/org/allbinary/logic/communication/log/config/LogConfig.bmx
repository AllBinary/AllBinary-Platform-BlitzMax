' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log.config
' juses DomSearchHelper EntryData Node DomNodeHelper BooleanUtil LogConfigData Exception BasicArrayListD BasicArrayList

Type LogConfig Extends JObject
    Field isEnabled_LogConfig_f:Int
    Field name_LogConfig:String
    Field description_LogConfig:String
    Field path_LogConfig:String
    Field fileName_LogConfig:String
    

    Method jinit_LogConfig:LogConfig(aName:String, aDescription:String, aPath:String, aFileName:String)
        Self.isEnabled_LogConfig_f = False
        Self.name_LogConfig = aName
        Self.description_LogConfig = aDescription
        Self.path_LogConfig = aPath
        Self.fileName_LogConfig = aFileName
        Return Self
    End Method
    

    Method jinit_LogConfig:LogConfig(node_l:Node)
        Local enabledValueNode:Node = DomSearchHelper_S.getNode(EntryData_S.getInstance().ENABLE, node_l.getChildNodes())
        Local isEnabledString:String = DomNodeHelper_S.getTextNodeValue(enabledValueNode)
        Self.isEnabled_LogConfig_f = BooleanUtil_S.getInstance().getFromString(isEnabledString)
        Local logConfigData_l:LogConfigData = LogConfigData_S.getInstance()
        Local nameValueNode:Node = DomSearchHelper_S.getNode(logConfigData_l.NAME, node_l.getChildNodes())
        Self.name_LogConfig = DomNodeHelper_S.getTextNodeValue(nameValueNode)
        Local descriptionValueNode:Node = DomSearchHelper_S.getNode(logConfigData_l.DESCRIPTION, node_l.getChildNodes())
        Self.description_LogConfig = DomNodeHelper_S.getTextNodeValue(descriptionValueNode)
        Local fileValueNode:Node = DomSearchHelper_S.getNode(logConfigData_l.FILE, node_l.getChildNodes())
        Self.fileName_LogConfig = DomNodeHelper_S.getTextNodeValue(fileValueNode)
        Return Self
    End Method
    

    Method getName:String()
        Return Self.name_LogConfig
    End Method
    

    Method isEnabled:Int()
        Return Self.isEnabled_LogConfig_f
    End Method
    

    Method enable()
        Self.isEnabled_LogConfig_f = True
    End Method
    

    Method disable()
        Self.isEnabled_LogConfig_f = False
    End Method
    

    Method getDescription:String()
        Return Self.description_LogConfig
    End Method
    

    Method getFileName:String()
        Return Self.fileName_LogConfig
    End Method
    

    Method setName(value:String)
        Self.name_LogConfig = value
    End Method
    

    Method setDescription(value:String)
        Self.description_LogConfig = value
    End Method
    

    Method setPath(value:String)
        Self.path_LogConfig = value
    End Method
    

    Method setFileName(value:String)
        Self.fileName_LogConfig = value
    End Method
    

    Method getTypeVector:BasicArrayList()
        Local logKeyVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Return logKeyVector
    End Method
End Type

Type LogConfig_S
    Global jinst:LogConfig_S

    Function jc:LogConfig_S()
        If jinst = Null Then
            jinst = New LogConfig_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

