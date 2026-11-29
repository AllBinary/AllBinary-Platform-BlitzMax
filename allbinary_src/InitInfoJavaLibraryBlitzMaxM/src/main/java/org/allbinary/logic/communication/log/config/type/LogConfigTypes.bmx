' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log.config.type
' juses BasicArrayListD BasicArrayList PreLogUtil LogConfigTypeFactory LoggingInitInfo Exception DomSearchHelper LogConfigTypeData Node DomNodeHelper LogConfigType

Type LogConfigTypes Extends JObject
    

    Method jinit_LogConfigTypes:LogConfigTypes()
        Return Self
    End Method
End Type

Type LogConfigTypes_S
    Global jinst:LogConfigTypes_S
    Field JSP_ERROR_NO_FUNCTION:String
    Field LOGGING:BasicArrayList

    Function jc:LogConfigTypes_S()
        If jinst = Null Then
            jinst = New LogConfigTypes_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.JSP_ERROR_NO_FUNCTION = "in JSP Not In Function"
        Self.LOGGING = New BasicArrayListD.jinit_BasicArrayListD()
        LogConfigTypes_S.init()
    End Method
    
    

    Function init()
        Try
            PreLogUtil_S.put("Initialize LogconfigTypes", "LogConfigTypes", "init()")
            LogConfigTypeFactory_S.getInstance()
            Local loggingInitInfo_l:LoggingInitInfo = New LoggingInitInfo.jinit_LoggingInitInfo()
            Local logConfigTypeVector:BasicArrayList = loggingInitInfo_l.getTypeList()
            PreLogUtil_S.put("Number Of Log Configs: " + String(loggingInitInfo_l.getNumberOfLogConfigs()), "LogConfigTypes", "init()")
            PreLogUtil_S.put("Number Of Log Config Type Names: " + String(logConfigTypeVector.size()), "LogConfigTypes", "init()")
            LogConfigTypes_S.jc().LOGGING.addAllList(logConfigTypeVector)
            LogConfigTypes_S.jc().LOGGING.add(LogConfigTypeFactory_S.getInstance().NETBEANS_MODULE)
        Catch e:Exception
            PreLogUtil_S.putSE("Unable to initialize LogConfigTypes", "LogConfigTypes", "init()", e)
        End Try
    End Function
    

    Function getInstance:LogConfigType(node_l:Node)
        Local nameValueNode:Node = DomSearchHelper_S.getNode(LogConfigTypeData_S.getInstance().NAME, node_l.getChildNodes())
        Local name:String = DomNodeHelper_S.getTextNodeValue(nameValueNode)
        Local descriptionValueNode:Node = DomSearchHelper_S.getNodeNoThrow(LogConfigTypeData_S.getInstance().DESCRIPTION, node_l.getChildNodes())
        If descriptionValueNode <> Null Then
            Local description:String = DomNodeHelper_S.getTextNodeValue(descriptionValueNode)
        End If
        Local availableLogConfigTypes:BasicArrayList = LogConfigType_S.jc().availableLogConfigTypes
        Local size:Int = availableLogConfigTypes.size()
        Local logConfigType_l:LogConfigType
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            logConfigType_l = LogConfigType(availableLogConfigTypes.get(index))
            If (logConfigType_l.getName()).Compare(name) = 0 Then
                Return logConfigType_l
            End If
                index :+ 1
            Wend
        End If
        Throw New Exception.jinit_Exception("No Such LogConfigType: " + name)
    End Function
End Type

