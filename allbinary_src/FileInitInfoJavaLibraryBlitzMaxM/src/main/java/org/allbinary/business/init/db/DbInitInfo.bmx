' Generated Code Do Not Modify
' package org.allbinary.business.init.db
' juses DbConnectionInfo CommonStrings Directory HttpData FREEBLISKET_PATH_GLOBALS LogConfigTypes LogConfigTypeFactory PreLogUtil AbPath URLGLOBALS StringUtil AbFile DataOutputStreamFactory AbDataOutputStream StreamUtil WeakCrypt DatabaseEncoder Exception AbFileInputStream AbDataInputStream

Type DbInitInfo Extends DbConnectionInfo
    Field commonStrings_DbInitInfo_t:CommonStrings
    Field directory_DbInitInfo_t:Directory
    Field httpData_DbInitInfo_t:HttpData
    Field GET_URL_DbInitInfo:String
    Field PACKAGE_DbInitInfo:String
    Field initFileName_DbInitInfo:String
    Field hasRead_DbInitInfo:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DbInitInfo()
        Self.commonStrings_DbInitInfo_t = CommonStrings_S.getInstance()
        Self.directory_DbInitInfo_t = Directory_S.getInstance()
        Self.httpData_DbInitInfo_t = HttpData_S.getInstance()
        Self.GET_URL_DbInitInfo = "getUrl"
        Self.PACKAGE_DbInitInfo = FREEBLISKET_PATH_GLOBALS_S.getInstance().DBINITPATH
        Self.hasRead_DbInitInfo = False
    End Method
    

    Method jinit_DbInitInfo:DbInitInfo(initFileName:String, read:Int)
        Self.jinit_DbConnectionInfo()
        Self.jfields_DbInitInfo()
        Self.initFileName_DbInitInfo = initFileName
        If read Then
            Self.updateIfNeeded()
        Else
            Self.setHasRead(True)
        End If
        Return Self
    End Method
    

    Method getUrl:String()
        Local url:String = Super.getUrl()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRELOADER) Then
            PreLogUtil_S.put(Self.httpData_DbInitInfo_t.URL_LABEL + url, Self, Self.GET_URL_DbInitInfo)
        End If
        Return url
    End Method
    

    Method write()
        Local PATH:AbPath = New AbPath.jinit_AbPath(URLGLOBALS_S.getWebappPath() + Self.PACKAGE_DbInitInfo, StringUtil_S.getInstance().EMPTY_STRING)
        Self.directory_DbInitInfo_t.create(PATH)
        Local FILEABPATH_l:AbPath = New AbPath.jinit_AbPath(URLGLOBALS_S.getWebappPath() + Self.PACKAGE_DbInitInfo, Self.initFileName_DbInitInfo)
        Try
            Local newFile:AbFile = AbFile_S.createAbFileFromAbPath(FILEABPATH_l)
            newFile.createNewFile()
            Local dataOutputStream:AbDataOutputStream = DataOutputStreamFactory_S.getInstance().getInstanceForAbFile(newFile)
            Try
                Local cryptedJdbcDriver:Int[] = JR.string_getBytes(New WeakCrypt.jinit_WeakCrypt(1).encrypt(Self.getJdbcDriver()))
                Local cryptedName:Int[] = JR.string_getBytes(New WeakCrypt.jinit_WeakCrypt(2).encrypt(Self.getName()))
                Local cryptedUserName:Int[] = JR.string_getBytes(New WeakCrypt.jinit_WeakCrypt(3).encrypt(Self.getUserName()))
                Local cryptedPassword:Int[] = JR.string_getBytes(New WeakCrypt.jinit_WeakCrypt(4).encrypt(Self.getPassword()))
                Local cryptedSchema:Int[] = JR.string_getBytes(New WeakCrypt.jinit_WeakCrypt(5).encrypt(Self.getSchema()))
                Local cryptedServer:Int[] = JR.string_getBytes(New WeakCrypt.jinit_WeakCrypt(6).encrypt(Self.getServer()))
                Local cryptedPort:Int[] = JR.string_getBytes(New WeakCrypt.jinit_WeakCrypt(7).encrypt(Self.getPort()))
                dataOutputStream.writeUTF(DatabaseEncoder_S.encode(cryptedJdbcDriver))
                dataOutputStream.writeUTF(DatabaseEncoder_S.encode(cryptedName))
                dataOutputStream.writeUTF(DatabaseEncoder_S.encode(cryptedUserName))
                dataOutputStream.writeUTF(DatabaseEncoder_S.encode(cryptedPassword))
                dataOutputStream.writeUTF(DatabaseEncoder_S.encode(cryptedSchema))
                dataOutputStream.writeUTF(DatabaseEncoder_S.encode(cryptedServer))
                dataOutputStream.writeUTF(DatabaseEncoder_S.encode(cryptedPort))
                Self.hasRead_DbInitInfo = False
            Finally
                StreamUtil_S.getInstance().close(dataOutputStream)
            End Try
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRELOADERERROR) Then
                PreLogUtil_S.putOE("Failed Write: " + FILEABPATH_l.toString(), Self, "write", e)
            End If
        End Try
    End Method
    

    Method load()
        Local FILEABPATH_l:AbPath = New AbPath.jinit_AbPath(URLGLOBALS_S.getWebappPath() + Self.PACKAGE_DbInitInfo, Self.initFileName_DbInitInfo)
        Try
            Local file:AbFile = AbFile_S.createAbFileFromAbPath(FILEABPATH_l)
            If file.isFile() Then
                Local iFile:AbFileInputStream = AbFileInputStream_S.createFromAbFile(file)
                Local iData:AbDataInputStream = New AbDataInputStream.jinit_AbDataInputStream(iFile)
                Try
                    Local decryptedJdbcDriver:String = JR.newString(DatabaseEncoder_S.decode(iData.readUTF()))
                    Local decryptedName:String = JR.newString(DatabaseEncoder_S.decode(iData.readUTF()))
                    Local decryptedUserName:String = JR.newString(DatabaseEncoder_S.decode(iData.readUTF()))
                    Local decryptedPassword:String = JR.newString(DatabaseEncoder_S.decode(iData.readUTF()))
                    Local decryptedSchema:String = JR.newString(DatabaseEncoder_S.decode(iData.readUTF()))
                    Local decryptedServer:String = JR.newString(DatabaseEncoder_S.decode(iData.readUTF()))
                    Local decryptedPort:String = JR.newString(DatabaseEncoder_S.decode(iData.readUTF()))
                    Self.setJdbcDriver(New WeakCrypt.jinit_WeakCrypt(1).decrypt(decryptedJdbcDriver))
                    Self.setName(New WeakCrypt.jinit_WeakCrypt(2).decrypt(decryptedName))
                    Self.setUserName(New WeakCrypt.jinit_WeakCrypt(3).decrypt(decryptedUserName))
                    Self.setPassword(New WeakCrypt.jinit_WeakCrypt(4).decrypt(decryptedPassword))
                    Self.setSchema(New WeakCrypt.jinit_WeakCrypt(5).decrypt(decryptedSchema))
                    Self.setServer(New WeakCrypt.jinit_WeakCrypt(6).decrypt(decryptedServer))
                    Self.setPort(New WeakCrypt.jinit_WeakCrypt(7).decrypt(decryptedPort))
                    Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
                Finally
                    StreamUtil_S.getInstance().close(iData)
                End Try
            Else
                Self.hasRead_DbInitInfo = False
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRELOADER) Then
                    PreLogUtil_S.put("Not a File - Failed Loading: " + FILEABPATH_l.toString(), Self, Self.commonStrings_DbInitInfo_t.LOAD)
                End If
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRELOADERERROR) Then
                PreLogUtil_S.putOE("Failed Loading: " + FILEABPATH_l.toString(), Self, Self.commonStrings_DbInitInfo_t.LOAD, e)
            End If
        End Try
    End Method
    

    Method setHasRead(value:Int)
        Self.hasRead_DbInitInfo = value
    End Method
    

    Method updateIfNeeded()
        Try
            If (Not Self.hasRead_DbInitInfo) Then
                Self.hasRead_DbInitInfo = True
                Self.load()
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRELOADERERROR) Then
                PreLogUtil_S.putOE(Self.commonStrings_DbInitInfo_t.EXCEPTION, Self, "updateIfNeeded", e)
            End If
        End Try
    End Method
    

    Method getName:String()
        Self.updateIfNeeded()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRELOADER) Then
            PreLogUtil_S.put("Name: " + Super.getName(), Self, "getName")
        End If
        Return Super.getName()
    End Method
    

    Method getUserName:String()
        Self.updateIfNeeded()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRELOADER) Then
            PreLogUtil_S.put("Name: " + JR.str(Super.getUserName()), Self, "getUserName")
        End If
        Return Super.getUserName()
    End Method
    

    Method getPassword:String()
        Self.updateIfNeeded()
        Return Super.getPassword()
    End Method
    

    Method getSchema:String()
        Self.updateIfNeeded()
        Return Super.getSchema()
    End Method
    

    Method getServer:String()
        Self.updateIfNeeded()
        Return Super.getServer()
    End Method
    

    Method getPort:String()
        Self.updateIfNeeded()
        Return Super.getPort()
    End Method
End Type

Type DbInitInfo_S
    Global jinst:DbInitInfo_S

    Function jc:DbInitInfo_S()
        If jinst = Null Then
            jinst = New DbInitInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

