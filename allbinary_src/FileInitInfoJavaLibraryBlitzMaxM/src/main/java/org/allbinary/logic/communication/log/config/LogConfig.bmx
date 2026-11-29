' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log.config
' juses DomSearchHelper EntryData Node DomNodeHelper BooleanUtil LogConfigData Exception StringMaker URLGLOBALS PATH_GLOBALS AbFile DomDocumentHelper AbFileLocalInputStream Document BasicArrayListD BasicArrayList LogConfigTypesData NodeList LogConfigTypeData LogConfigTypes LogConfigType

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
    

    Method getDoc:Document()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(URLGLOBALS_S.getWebappPath())
        stringBuffer.append(PATH_GLOBALS_S.getInstance().INIT_PATH)
        stringBuffer.append(Self.getFileName())
        Local file:AbFile = AbFile_S.createAbFile(stringBuffer.toString())
        Local document_l:Document = DomDocumentHelper_S.create(New AbFileLocalInputStream.jinit_AbFileLocalInputStream(file))
        Return document_l
    End Method
    

    Method getTypeVector:BasicArrayList()
        Local logKeyVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local document_l:Document = Self.getDoc()
        Local logConfigTypesNodeList:NodeList = document_l.getElementsByTagName(LogConfigTypesData_S.getInstance().NAME)
        Local logConfigTypesNode:Node = logConfigTypesNodeList.item(0)
        Local logConfigTypeNodeVector:BasicArrayList = DomSearchHelper_S.getAllNodes(LogConfigTypeData_S.getInstance().NAME, logConfigTypesNode.getChildNodes())
        Local size:Int = logConfigTypeNodeVector.size()
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < size
            Local node_l:Node = Node(logConfigTypeNodeVector.get(i))
            Local logType:LogConfigType = LogConfigTypes_S.getInstance(node_l)
            logKeyVector.add(logType)
                i :+ 1
            Wend
        End If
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

