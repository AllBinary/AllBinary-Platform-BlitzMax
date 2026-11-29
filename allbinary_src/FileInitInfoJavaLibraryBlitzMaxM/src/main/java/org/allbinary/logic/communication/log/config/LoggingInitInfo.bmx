' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log.config
' juses PATH_GLOBALS BasicArrayList URLGLOBALS AbPath AbFile DomDocumentHelper AbFileLocalInputStream Document Exception LogConfigsData NodeList Node DomSearchHelper LogConfigData BasicArrayListD LogConfig XmlDocumentHelper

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
            Local document_l:Document = LoggingInitInfo_S.getDoc()
            Return XmlDocumentHelper_S.toString(document_l)
        Catch e:Exception
            Return "Error"
        End Try
        Return ""
    End Method
End Type

Type LoggingInitInfo_S
    Global jinst:LoggingInitInfo_S
    Field INITFILENAME:String
    Field PACKAGE:String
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
        Self.INITFILENAME = "logConfig.xml"
        Self.PACKAGE = PATH_GLOBALS_S.getInstance().INIT_PATH
        Self.logConfigInfoList = Null
        Self.hasRead = False
    End Method
    

    Function getDoc:Document()
        Local path:String = URLGLOBALS_S.getWebappPath() + LoggingInitInfo_S.jc().PACKAGE
        Local FILEABPATH:AbPath = New AbPath.jinit_AbPath(path, LoggingInitInfo_S.jc().INITFILENAME)
        Local file:AbFile = AbFile_S.createAbFileFromAbPath(FILEABPATH)
        Local document_l:Document = DomDocumentHelper_S.create(New AbFileLocalInputStream.jinit_AbFileLocalInputStream(file))
        Return document_l
    End Function
    

    Function write()
        Try
            LoggingInitInfo_S.jc().hasRead = False
        Catch e:Exception
            Throw e
        End Try
    End Function
    

    Function read()
        Try
            Local document_l:Document = LoggingInitInfo_S.getDoc()
            Local logConfigsNodeList:NodeList = document_l.getElementsByTagName(LogConfigsData_S.getInstance().NAME)
            Local logConfigsNode:Node = logConfigsNodeList.item(0)
            Local logConfigNodeVector:BasicArrayList = DomSearchHelper_S.getAllNodes(LogConfigData_S.getInstance().NAME, logConfigsNode.getChildNodes())
            LoggingInitInfo_S.jc().logConfigInfoList = New BasicArrayListD.jinit_BasicArrayListD()
            Local size:Int = logConfigNodeVector.size()
            If 1 Then
                Local i:Int = 0
                #jl1
                While i < size
                Local node_l:Node = Node(logConfigNodeVector.get(i))
                Local logConfigInfo:LogConfig = New LogConfig.jinit_LogConfig(node_l)
                LoggingInitInfo_S.jc().logConfigInfoList.add(logConfigInfo)
                    i :+ 1
                Wend
            End If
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
    

    Function set(logConfigInfoVector:BasicArrayList)
        LoggingInitInfo_S.jc().logConfigInfoList = logConfigInfoVector
    End Function
    

    Function get:BasicArrayList()
        LoggingInitInfo_S.updateIfNeeded()
        Return LoggingInitInfo_S.jc().logConfigInfoList
    End Function
    

    Function getTypeNameList:BasicArrayList()
        LoggingInitInfo_S.updateIfNeeded()
        Local allLogTypeVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local size:Int = LoggingInitInfo_S.jc().logConfigInfoList.size()
        If 1 Then
            Local index:Int = 0
            #jl2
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
    

    Function getTypeList:BasicArrayList()
        LoggingInitInfo_S.updateIfNeeded()
        Local allLogTypeVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local size:Int = LoggingInitInfo_S.jc().logConfigInfoList.size()
        If 1 Then
            Local index:Int = 0
            #jl3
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

