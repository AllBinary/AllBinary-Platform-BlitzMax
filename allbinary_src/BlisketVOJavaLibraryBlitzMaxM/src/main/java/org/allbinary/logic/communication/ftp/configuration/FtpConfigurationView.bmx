' Generated Code Do Not Modify
' package org.allbinary.logic.communication.ftp.configuration
' juses DomNodeInterface FtpConfigurationInterface FtpConfiguration NodeList DomNodeHelper FtpConfigurationData Node Exception FtpConfigurationMapping HashMap ModDomHelper Document

Type FtpConfigurationView Extends JObject Implements DomNodeInterface
    Field ftpConfigurationInterface_FtpConfigurationView_t:FtpConfigurationInterface
    

    Method jinit_FtpConfigurationView:FtpConfigurationView(node_l:Node)
        Self.setFtpConfigurationInterface(jcast_FtpConfigurationView_ftpconfigurationinterface(New FtpConfiguration.jinit_FtpConfiguration()))
        Local chileNodeList:NodeList = node_l.getChildNodes()
        Local server:String = DomNodeHelper_S.getTextNodeValue(FtpConfigurationData_S.jc().SERVER, chileNodeList)
        Self.getFtpConfigurationInterface().setServer(server)
        Local userName:String = DomNodeHelper_S.getTextNodeValue(FtpConfigurationData_S.jc().USERNAME, chileNodeList)
        Self.getFtpConfigurationInterface().setUserName(userName)
        Local password:String = DomNodeHelper_S.getTextNodeValue(FtpConfigurationData_S.jc().PASSWORD, chileNodeList)
        Self.getFtpConfigurationInterface().setPassword(password)
        Local path:String = DomNodeHelper_S.getTextNodeValue(FtpConfigurationData_S.jc().PATH, chileNodeList)
        Self.getFtpConfigurationInterface().setPath(path)
        Return Self
    End Method
    

    Method jinit_FtpConfigurationView:FtpConfigurationView(ftpConfigurationInterface_l:FtpConfigurationInterface)
        Self.setFtpConfigurationInterface(ftpConfigurationInterface_l)
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local ftpConfigurationMapping_l:FtpConfigurationMapping = New FtpConfigurationMapping.jinit_FtpConfigurationMapping(Self.getFtpConfigurationInterface())
        Local hashMap_l:HashMap = ftpConfigurationMapping_l.toHashMap()
        Local node_l:Node = ModDomHelper_S.createNameValueNodes(document_l, FtpConfigurationData_S.jc().NAME, hashMap_l)
        Return node_l
    End Method
    

    Method getFtpConfigurationInterface:FtpConfigurationInterface()
        Return Self.ftpConfigurationInterface_FtpConfigurationView_t
    End Method
    

    Method setFtpConfigurationInterface(ftpConfigurationInterface_l:FtpConfigurationInterface)
        Self.ftpConfigurationInterface_FtpConfigurationView_t = ftpConfigurationInterface_l
    End Method
End Type

Type FtpConfigurationView_S
    Global jinst:FtpConfigurationView_S

    Function jc:FtpConfigurationView_S()
        If jinst = Null Then
            jinst = New FtpConfigurationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_FtpConfigurationView_ftpconfigurationinterface:FtpConfigurationInterface(o:Object)
    Return FtpConfigurationInterface(o)
End Function

