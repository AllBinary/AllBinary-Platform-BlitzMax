' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefronts
' juses BasicStoreFrontInterface StoreFrontData UserData EntryData HashMap URLGLOBALS Tokenizer CommonSeps BasicArrayListD BasicArrayList Exception

Type BasicStoreFront Extends JObject Implements BasicStoreFrontInterface
    Field name_BasicStoreFront:String
    Field userName_BasicStoreFront:String
    Field basketName_BasicStoreFront:String
    Field homeHostName_BasicStoreFront:String
    Field homeHostNamePath_BasicStoreFront:String
    Field hostName_BasicStoreFront:String
    Field hostNamePath_BasicStoreFront:String
    Field testHomeHostName_BasicStoreFront:String
    Field testHomeHostNamePath_BasicStoreFront:String
    Field testHostName_BasicStoreFront:String
    Field testHostNamePath_BasicStoreFront:String
    Field imagePath_BasicStoreFront:String
    Field staticPath_BasicStoreFront:String
    Field categoryPath_BasicStoreFront:String
    Field inventoryControl_BasicStoreFront:String
    Field subStores_BasicStoreFront:String
    Field tagLocation_BasicStoreFront:String
    Field packageLocation_BasicStoreFront:String
    Field ftp_BasicStoreFront:String
    Field ftpPath_BasicStoreFront:String
    Field ftpUserName_BasicStoreFront:String
    Field ftpPassword_BasicStoreFront:String
    Field testFtp_BasicStoreFront:String
    Field testFtpPath_BasicStoreFront:String
    Field testFtpUserName_BasicStoreFront:String
    Field testFtpPassword_BasicStoreFront:String
    Field timeCreated_BasicStoreFront:String
    Field lastModified_BasicStoreFront:String
    

    Method jinit_BasicStoreFront:BasicStoreFront()
        Return Self
    End Method
    

    Method jinit_BasicStoreFront:BasicStoreFront(storeHashMap:HashMap)
        Local storeFrontData_l:StoreFrontData = StoreFrontData_S.getInstance()
        Self.name_BasicStoreFront = String(storeHashMap.get(storeFrontData_l.NAME))
        Self.userName_BasicStoreFront = String(storeHashMap.get(UserData_S.jc().USERNAME))
        Self.basketName_BasicStoreFront = String(storeHashMap.get(storeFrontData_l.NAME))
        Self.homeHostName_BasicStoreFront = String(storeHashMap.get(storeFrontData_l.HOMEHOSTNAME))
        Self.homeHostNamePath_BasicStoreFront = String(storeHashMap.get(storeFrontData_l.HOMEHOSTNAMEPATH))
        Self.hostName_BasicStoreFront = String(storeHashMap.get(storeFrontData_l.HOSTNAME))
        Self.hostNamePath_BasicStoreFront = String(storeHashMap.get(storeFrontData_l.HOSTNAMEPATH))
        Self.testHomeHostName_BasicStoreFront = String(storeHashMap.get(storeFrontData_l.TESTHOMEHOSTNAME))
        Self.testHomeHostNamePath_BasicStoreFront = String(storeHashMap.get(storeFrontData_l.TESTHOMEHOSTNAMEPATH))
        Self.testHostName_BasicStoreFront = String(storeHashMap.get(storeFrontData_l.TESTHOSTNAME))
        Self.testHostNamePath_BasicStoreFront = String(storeHashMap.get(storeFrontData_l.TESTHOSTNAMEPATH))
        Self.imagePath_BasicStoreFront = String(storeHashMap.get(storeFrontData_l.IMAGEPATH))
        Self.staticPath_BasicStoreFront = String(storeHashMap.get(storeFrontData_l.STATICPATH))
        Self.categoryPath_BasicStoreFront = String(storeHashMap.get(storeFrontData_l.CATEGORYPATH))
        Self.inventoryControl_BasicStoreFront = String(storeHashMap.get(storeFrontData_l.INVENTORYCONTROL))
        Self.subStores_BasicStoreFront = String(storeHashMap.get(storeFrontData_l.SUBSTORES))
        Self.tagLocation_BasicStoreFront = String(storeHashMap.get(storeFrontData_l.TAGLOCATION))
        Self.packageLocation_BasicStoreFront = String(storeHashMap.get(storeFrontData_l.PACKAGELOCATION))
        Self.ftp_BasicStoreFront = String(storeHashMap.get(storeFrontData_l.FTP))
        Self.ftpPath_BasicStoreFront = String(storeHashMap.get(storeFrontData_l.FTPPATH))
        Self.ftpUserName_BasicStoreFront = String(storeHashMap.get(storeFrontData_l.FTPUSERNAME))
        Self.ftpPassword_BasicStoreFront = String(storeHashMap.get(storeFrontData_l.FTPPASSWORD))
        Self.testFtp_BasicStoreFront = String(storeHashMap.get(storeFrontData_l.TESTFTP))
        Self.testFtpPath_BasicStoreFront = String(storeHashMap.get(storeFrontData_l.TESTFTPPATH))
        Self.testFtpUserName_BasicStoreFront = String(storeHashMap.get(storeFrontData_l.TESTFTPUSERNAME))
        Self.testFtpPassword_BasicStoreFront = String(storeHashMap.get(storeFrontData_l.TESTFTPPASSWORD))
        Self.timeCreated_BasicStoreFront = String(storeHashMap.get(EntryData_S.getInstance().TIMECREATED))
        Self.lastModified_BasicStoreFront = String(storeHashMap.get(EntryData_S.getInstance().LASTMODIFIED))
        Return Self
    End Method
    

    Method getTestHtmlPath:String()
        Return (JR.str(URLGLOBALS_S.getTestHtmlPath()) + Self.getCurrentHostNamePath())
    End Method
    

    Method getCurrentHostName:String()
        Local location:String = Null
        If URLGLOBALS_S.isTestingMode() Then
            location = Self.getTestHostName()
        Else
            location = Self.getHostName()
        End If
        Return location
    End Method
    

    Method getCurrentHostNamePath:String()
        Local location:String = Null
        If URLGLOBALS_S.isTestingMode() Then
            location = Self.getTestHostNamePath()
        Else
            location = Self.getHostNamePath()
        End If
        Return location
    End Method
    

    Method getCurrentHomeHostName:String()
        Local location:String = Null
        If URLGLOBALS_S.isTestingMode() Then
            location = Self.getTestHomeHostName()
        Else
            location = Self.getHomeHostName()
        End If
        Return location
    End Method
    

    Method getCurrentHomeHostNamePath:String()
        Local location:String = Null
        If URLGLOBALS_S.isTestingMode() Then
            location = Self.getTestHomeHostNamePath()
        Else
            location = Self.getHomeHostNamePath()
        End If
        Return location
    End Method
    

    Method getName:String()
        Return Self.name_BasicStoreFront
    End Method
    

    Method getUserName:String()
        Return Self.userName_BasicStoreFront
    End Method
    

    Method getBasketName:String()
        Return Self.basketName_BasicStoreFront
    End Method
    

    Method getHomeHostName:String()
        Return Self.homeHostName_BasicStoreFront
    End Method
    

    Method getHomeHostNamePath:String()
        Return Self.homeHostNamePath_BasicStoreFront
    End Method
    

    Method getHostName:String()
        Return Self.hostName_BasicStoreFront
    End Method
    

    Method getHostNamePath:String()
        Return Self.hostNamePath_BasicStoreFront
    End Method
    

    Method getTestHomeHostName:String()
        Return Self.testHomeHostName_BasicStoreFront
    End Method
    

    Method getTestHomeHostNamePath:String()
        Return Self.testHomeHostNamePath_BasicStoreFront
    End Method
    

    Method getTestHostName:String()
        Return Self.testHostName_BasicStoreFront
    End Method
    

    Method getTestHostNamePath:String()
        Return Self.testHostNamePath_BasicStoreFront
    End Method
    

    Method getStaticPath:String()
        Return Self.staticPath_BasicStoreFront
    End Method
    

    Method getCategoryPath:String()
        Return Self.categoryPath_BasicStoreFront
    End Method
    

    Method getInventoryControl:String()
        Return Self.inventoryControl_BasicStoreFront
    End Method
    

    Method getSubStores:BasicArrayList()
        Try
            Local tokenizer_l:Tokenizer = New Tokenizer.jinit_Tokenizer(CommonSeps_S.getInstance().SEMICOLON)
            Local subStoreVector:BasicArrayList = tokenizer_l.getTokensFromString(Self.subStores_BasicStoreFront, New BasicArrayListD.jinit_BasicArrayListD())
            Return subStoreVector
        Catch e:Exception
            Throw e
        End Try
        Return Null
    End Method
    

    Method getTagLocation:String()
        Return Self.tagLocation_BasicStoreFront
    End Method
    

    Method getPackageLocation:String()
        Return Self.packageLocation_BasicStoreFront
    End Method
    

    Method getFtp:String()
        Return Self.ftp_BasicStoreFront
    End Method
    

    Method getFtpUserName:String()
        Return Self.ftpUserName_BasicStoreFront
    End Method
    

    Method getFtpPassword:String()
        Return Self.ftpPassword_BasicStoreFront
    End Method
    

    Method getTestFtp:String()
        Return Self.testFtp_BasicStoreFront
    End Method
    

    Method getTestFtpUserName:String()
        Return Self.testFtpUserName_BasicStoreFront
    End Method
    

    Method getTestFtpPassword:String()
        Return Self.testFtpPassword_BasicStoreFront
    End Method
    

    Method getFtpPath:String()
        Return Self.ftpPath_BasicStoreFront
    End Method
    

    Method getTestFtpPath:String()
        Return Self.testFtpPath_BasicStoreFront
    End Method
    

    Method getTimeCreated:String()
        Return Self.timeCreated_BasicStoreFront
    End Method
    

    Method getLastModified:String()
        Return Self.lastModified_BasicStoreFront
    End Method
End Type

Type BasicStoreFront_S
    Global jinst:BasicStoreFront_S

    Function jc:BasicStoreFront_S()
        If jinst = Null Then
            jinst = New BasicStoreFront_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

