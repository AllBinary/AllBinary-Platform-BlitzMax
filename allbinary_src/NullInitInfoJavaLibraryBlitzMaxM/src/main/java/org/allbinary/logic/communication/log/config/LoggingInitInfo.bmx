' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log.config
' juses BasicArrayList Exception BasicArrayListD LogConfig

Type LoggingInitInfo Extends JObject
    

    Method jinit_LoggingInitInfo:LoggingInitInfo()
        Return Self
    End Method
    

    Method isValid:Int()
        Try
            Return True
        Catch e:Exception
            Return False
        End Try
        Return False
    End Method
    

    Method getNumberOfLogConfigs:Int()
        Return LoggingInitInfo_S.jc().logConfigInfoList.size()
    End Method
    

    Method toString:String()
        Try
            Return ""
        Catch e:Exception
            Return "Error"
        End Try
        Return ""
    End Method
End Type

Type LoggingInitInfo_S
    Global jinst:LoggingInitInfo_S
    Field logConfigInfoList:BasicArrayList
    Field hasRead:Int

    Function jc:LoggingInitInfo_S()
        If jinst = Null Then
            jinst = New LoggingInitInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.logConfigInfoList = Null
        Self.hasRead = False
    End Method
    

    Function write()
        Try
            LoggingInitInfo_S.jc().hasRead = False
        Catch e:Exception
            Throw e
        End Try
    End Function
    

    Function read()
        Try
        Catch e:Exception
            Throw e
        End Try
    End Function
    

    Function setHasRead(value:Int)
        LoggingInitInfo_S.jc().hasRead = value
    End Function
    

    Function updateIfNeeded()
        If (Not LoggingInitInfo_S.jc().hasRead) Then
            LoggingInitInfo_S.read()
            LoggingInitInfo_S.jc().hasRead = True
            If LoggingInitInfo_S.jc().logConfigInfoList = Null Then
                Throw New Exception.jinit_Exception("Read Failed")
            End If
        End If
    End Function
    

    Function set(logConfigInfoList:BasicArrayList)
        LoggingInitInfo_S.jc().logConfigInfoList = logConfigInfoList
    End Function
    

    Function get:BasicArrayList()
        LoggingInitInfo_S.updateIfNeeded()
        Return LoggingInitInfo_S.jc().logConfigInfoList
    End Function
    

    Function getTypeList:BasicArrayList()
        LoggingInitInfo_S.updateIfNeeded()
        Local allLogTypeVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local size:Int = LoggingInitInfo_S.jc().logConfigInfoList.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local logConfigInfo:LogConfig = LogConfig(LoggingInitInfo_S.jc().logConfigInfoList.objectArray[index])
            Local logTypeVector:BasicArrayList = logConfigInfo.getTypeVector()
            If logConfigInfo.isEnabled() Then
                allLogTypeVector.addAllList(logTypeVector)
            End If
                index :+ 1
            Wend
        End If
        Return allLogTypeVector
    End Function
End Type

