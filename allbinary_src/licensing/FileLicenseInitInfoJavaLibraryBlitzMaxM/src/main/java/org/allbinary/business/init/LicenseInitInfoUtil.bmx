' Generated Code Do Not Modify
' package org.allbinary.business.init
' juses LogUtil StringUtil URLGLOBALS PATH_GLOBALS TsUtil DataOutputStreamFactory AbDataOutputStream WeakCrypt DatabaseEncoder FileStreamFactory Exception LicenseInitInfo AbFileInputStream AbDataInputStream StringMaker CommonLabels

Type LicenseInitInfoUtil Extends JObject
    Field logUtil_t:LogUtil
    Field stringUtil_LicenseInitInfoUtil_t:StringUtil
    Field INITFILENAME:String
    Field ABOUT:String
    Field PRIVACY_POLICY:String
    Field filePath_LicenseInitInfoUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LicenseInitInfoUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.stringUtil_LicenseInitInfoUtil_t = StringUtil_S.getInstance()
        Self.INITFILENAME = "licenseinitdata.dat"
        Self.ABOUT = "about"
        Self.PRIVACY_POLICY = "privacy_policy"
        Self.filePath_LicenseInitInfoUtil = Self.stringUtil_LicenseInitInfoUtil_t.EMPTY_STRING
    End Method

    Method jinit_LicenseInitInfoUtil:LicenseInitInfoUtil()
        Self.jfields_LicenseInitInfoUtil()
        Return Self
    End Method
    

    Method setFilePath(filePath:String)
        Self.filePath_LicenseInitInfoUtil = filePath
    End Method
    

    Method write(initData:LicenseInitInfo)
        If Self.filePath_LicenseInitInfoUtil = Self.stringUtil_LicenseInitInfoUtil_t.EMPTY_STRING Then
            Local jhaN71233:String = URLGLOBALS_S.getMainPath(); Self.filePath_LicenseInitInfoUtil = jhaN71233 + PATH_GLOBALS_S.getInstance().INIT_PATH
        End If
        Try
            Local tsUtil_l:TsUtil = TsUtil_S.getInstance()
            Local dataOutputStream:AbDataOutputStream = DataOutputStreamFactory_S.getInstance().getInstance(Self.filePath_LicenseInitInfoUtil, Self.INITFILENAME)
            Local licenseIdCrypted:Int[] = tsUtil_l.getByteArray(New WeakCrypt.jinit_WeakCrypt(1).encrypt(initData.getLicenseId()))
            dataOutputStream.writeUTF(DatabaseEncoder_S.encode(licenseIdCrypted))
            Local numberOfLicenseServers:Int = initData.getNumberOfServers()
            dataOutputStream.writeInt(numberOfLicenseServers)
            Local licenseServerCrypted:Int[]
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < numberOfLicenseServers
                licenseServerCrypted = tsUtil_l.getByteArray(New WeakCrypt.jinit_WeakCrypt(3).encrypt(initData.getServer(index)))
                dataOutputStream.writeUTF(DatabaseEncoder_S.encode(licenseServerCrypted))
                    index :+ 1
                Wend
            End If
        Catch e:Exception
            Self.logUtil_t.put("Command Failed: " + Self.INITFILENAME, Self, "write", e)
            FileStreamFactory_S.getInstance().delete_(Self.filePath_LicenseInitInfoUtil, Self.INITFILENAME)
            Throw e
        End Try
    End Method
    

    Method read:LicenseInitInfo()
        Return Self.readAgain(0)
    End Method
    

    Method readAgain:LicenseInitInfo(initializeCounter:Int)
        Local METHOD_NAME:String = "readAgain"
        If Self.filePath_LicenseInitInfoUtil = Self.stringUtil_LicenseInitInfoUtil_t.EMPTY_STRING Then
            Local jhaN72290:String = URLGLOBALS_S.getMainPath(); Self.filePath_LicenseInitInfoUtil = jhaN72290 + PATH_GLOBALS_S.getInstance().INIT_PATH
        End If
        Try
            Self.logUtil_t.putF("LicenseInitInfo File: " + Self.INITFILENAME, Self, METHOD_NAME)
            Local fileStreamFactory_l:FileStreamFactory = FileStreamFactory_S.getInstance()
            Local iFile:AbFileInputStream = fileStreamFactory_l.getFileInputStreamInstance(Self.filePath_LicenseInitInfoUtil, Self.INITFILENAME)
            If iFile <> Null Then
                Local iData:AbDataInputStream = New AbDataInputStream.jinit_AbDataInputStream(iFile)
                Local initInfo:LicenseInitInfo = New LicenseInitInfo.jinit_LicenseInitInfo()
                Local decodedByteArray:Int[] = DatabaseEncoder_S.decode(iData.readUTF())
                Local licenseIdDecoded:String = JR.newString(decodedByteArray)
                initInfo.setLicenseId(New WeakCrypt.jinit_WeakCrypt(1).decrypt(licenseIdDecoded))
                Local numberOfLicenseServers:Int = iData.readInt()
                Local NEXT_FILE:String = New StringMaker.jinit_StringMaker().append(CommonLabels_S.getInstance().NEXT_).append(" License Server From File: ").toString()
                Local licenseServerDecoded:String = ""
                If 1 Then
                    Local index:Int = 0
                    #jl2
                    While index < numberOfLicenseServers
                    decodedByteArray = DatabaseEncoder_S.decode(iData.readUTF())
                    licenseServerDecoded = JR.newString(decodedByteArray)
                    initInfo.setServer(New WeakCrypt.jinit_WeakCrypt(3).decrypt(licenseServerDecoded), index)
                    Self.logUtil_t.putF(NEXT_FILE + initInfo.getServer(index), Self, METHOD_NAME)
                        index :+ 1
                    Wend
                End If
                Return initInfo
            Else
                Throw New Exception.jinit_Exception("Could Not Load License InitInfo: " + Self.INITFILENAME)
            End If
        Catch e:Exception
            Try
                Self.logUtil_t.put("Command Failed: " + Self.INITFILENAME, Self, METHOD_NAME, e)
            Catch e2:Exception
                Self.logUtil_t.put("LicenseInitInfo Read Retry: " + Self.INITFILENAME, Self, "readAgain()", e2)
            End Try
            Throw New Exception.jinit_Exception("LicenseInitInfo Read Error: " + Self.INITFILENAME)
        End Try
        Return Null
    End Method
    

    Method getFilePath:String()
        Return Self.filePath_LicenseInitInfoUtil
    End Method
End Type

Type LicenseInitInfoUtil_S
    Global jinst:LicenseInitInfoUtil_S
    Field instance:LicenseInitInfoUtil

    Function jc:LicenseInitInfoUtil_S()
        If jinst = Null Then
            jinst = New LicenseInitInfoUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LicenseInitInfoUtil.jinit_LicenseInitInfoUtil()
    End Method
    

    Function getInstance:LicenseInitInfoUtil()
        Return LicenseInitInfoUtil_S.jc().instance
    End Function
End Type

