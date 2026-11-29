' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefront
' juses StoreFrontInterface LogUtil CommonStrings Directory StringUtil AbPathUtil AbPath ContextConfigurationInterface AbPathData ContextConfiguration RequestParams LogConfigTypes LogConfigTypeFactory ContextConfigurationInterfaceFactory HttpServletRequest Exception StoreFrontData DomDocumentHelper Document HashMap UserData StringValidationUtil EntryData StringEscapeUtils SpecialCharacterUtil CommonSeps Replace JBoolean StringMaker URLGLOBALS Tokenizer BasicArrayListD BasicArrayList FREEBLISKET_PATH_GLOBALS AbFile FileUtil ContextConfigurationDomDocumentMapping Calendar JLong StdUtil

Type StoreFront Extends JObject Implements StoreFrontInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field directory_StoreFront_t:Directory
    Field stringUtil_StoreFront_t:StringUtil
    Field abPathUtil_StoreFront_t:AbPathUtil
    Field name_StoreFront:String
    Field basketName_StoreFront:String
    Field homeHostName_StoreFront:String
    Field homeHostNamePath_StoreFront:AbPath
    Field hostName_StoreFront:String
    Field hostNamePath_StoreFront:AbPath
    Field testHomeHostName_StoreFront:String
    Field testHomeHostNamePath_StoreFront:AbPath
    Field testHostName_StoreFront:String
    Field testHostNamePath_StoreFront:AbPath
    Field imagePath_StoreFront:AbPath
    Field staticPath_StoreFront:AbPath
    Field categoryPath_StoreFront:AbPath
    Field inventoryControl_StoreFront:String
    Field contextConfigurationInterface_StoreFront_t:ContextConfigurationInterface
    Field subStores_StoreFront:String
    Field tagLocation_StoreFront:String
    Field packageLocation_StoreFront:String
    Field ftp_StoreFront:String
    Field ftpPath_StoreFront:AbPath
    Field ftpUserName_StoreFront:String
    Field ftpPassword_StoreFront:String
    Field testFtp_StoreFront:String
    Field testFtpPath_StoreFront:AbPath
    Field testFtpUserName_StoreFront:String
    Field testFtpPassword_StoreFront:String
    Field timeCreated_StoreFront:String
    Field lastModified_StoreFront:String
    Field MINCHAR_StoreFront:Int
    Field MINSTORENAMELENGTH_StoreFront:Int
    Field MAXCHAR_StoreFront:Int
    Field EMPTY_STRING_StoreFront:String
    Field ONE_EMPTY_STRING_ARRAY_StoreFront:String[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreFront()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.directory_StoreFront_t = Directory_S.getInstance()
        Self.stringUtil_StoreFront_t = StringUtil_S.getInstance()
        Self.abPathUtil_StoreFront_t = AbPathUtil_S.getInstance()
        Self.name_StoreFront = Self.stringUtil_StoreFront_t.EMPTY_STRING
        Self.basketName_StoreFront = Self.stringUtil_StoreFront_t.EMPTY_STRING
        Self.homeHostName_StoreFront = Self.stringUtil_StoreFront_t.EMPTY_STRING
        Self.homeHostNamePath_StoreFront = Self.abPathUtil_StoreFront_t.NO_ABPATH
        Self.hostName_StoreFront = Self.stringUtil_StoreFront_t.EMPTY_STRING
        Self.hostNamePath_StoreFront = Self.abPathUtil_StoreFront_t.NO_ABPATH
        Self.testHomeHostName_StoreFront = Self.stringUtil_StoreFront_t.EMPTY_STRING
        Self.testHomeHostNamePath_StoreFront = Self.abPathUtil_StoreFront_t.NO_ABPATH
        Self.testHostName_StoreFront = Self.stringUtil_StoreFront_t.EMPTY_STRING
        Self.testHostNamePath_StoreFront = Self.abPathUtil_StoreFront_t.NO_ABPATH
        Self.imagePath_StoreFront = Self.abPathUtil_StoreFront_t.NO_ABPATH
        Self.staticPath_StoreFront = Self.abPathUtil_StoreFront_t.NO_ABPATH
        Self.categoryPath_StoreFront = Self.abPathUtil_StoreFront_t.NO_ABPATH
        Self.inventoryControl_StoreFront = Self.stringUtil_StoreFront_t.EMPTY_STRING
        Self.subStores_StoreFront = Self.stringUtil_StoreFront_t.EMPTY_STRING
        Self.tagLocation_StoreFront = Self.stringUtil_StoreFront_t.EMPTY_STRING
        Self.packageLocation_StoreFront = Self.stringUtil_StoreFront_t.EMPTY_STRING
        Self.ftp_StoreFront = Self.stringUtil_StoreFront_t.EMPTY_STRING
        Self.ftpPath_StoreFront = Self.abPathUtil_StoreFront_t.NO_ABPATH
        Self.ftpUserName_StoreFront = Self.stringUtil_StoreFront_t.EMPTY_STRING
        Self.ftpPassword_StoreFront = Self.stringUtil_StoreFront_t.EMPTY_STRING
        Self.testFtp_StoreFront = Self.stringUtil_StoreFront_t.EMPTY_STRING
        Self.testFtpPath_StoreFront = Self.abPathUtil_StoreFront_t.NO_ABPATH
        Self.testFtpUserName_StoreFront = Self.stringUtil_StoreFront_t.EMPTY_STRING
        Self.testFtpPassword_StoreFront = Self.stringUtil_StoreFront_t.EMPTY_STRING
        Self.timeCreated_StoreFront = Self.stringUtil_StoreFront_t.EMPTY_STRING
        Self.lastModified_StoreFront = Self.stringUtil_StoreFront_t.EMPTY_STRING
        Self.MINCHAR_StoreFront = 0
        Self.MINSTORENAMELENGTH_StoreFront = 1
        Self.MAXCHAR_StoreFront = 255
        Self.EMPTY_STRING_StoreFront = StringUtil_S.getInstance().EMPTY_STRING
        Self.ONE_EMPTY_STRING_ARRAY_StoreFront = StringUtil_S.getInstance().ONE_EMPTY_STRING_ARRAY
    End Method
    

    Method jinit_StoreFront:StoreFront()
        Self.jfields_StoreFront()
        Self.contextConfigurationInterface_StoreFront_t = New ContextConfiguration.jinit_ContextConfiguration()
        Return Self
    End Method
    

    Method jinit_StoreFront:StoreFront(request:HttpServletRequest)
        Self.jfields_StoreFront()
        Self.getFormData(New RequestParams.jinit_RequestParams(request).toHashMap())
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
            Self.logUtil_t.putF("TWB- needs update for adding and updating context configuration - currently defaults to admin context config", Self, "StoreFront")
        End If
        Self.setContextConfigurationInterface(ContextConfigurationInterfaceFactory_S.getInstance().getInstance("Admin"))
        Return Self
    End Method
    

    Method jinit_StoreFront:StoreFront(hashMap_l:HashMap)
        Self.jfields_StoreFront()
        Self.getFormData(hashMap_l)
        Local domDocumentString:String = String(hashMap_l.get(StoreFrontData_S.getInstance().CONFIGURATION))
        If domDocumentString = Null Then
            Local document_l:Document = DomDocumentHelper_S.create(domDocumentString)
            Self.setContextConfigurationInterface(ContextConfigurationInterfaceFactory_S.getInstance().getInstance(document_l))
        End If
        Return Self
    End Method
    

    Method isColumn:Int(columnName:String)
        If ((columnName).Compare(StoreFrontData_S.getInstance().NAME) = 0) Or ((columnName).Compare(UserData_S.jc().MAINEMAIL) = 0) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method createPath:AbPath(key:String, hashMap_l:HashMap)
        Return New AbPath.jinit_AbPath(Self.create(Self.EMPTY_STRING_StoreFront, key, hashMap_l), StringUtil_S.getInstance().EMPTY_STRING)
    End Method
    

    Method createPath:AbPath(append:String, key:String, hashMap_l:HashMap)
        Return New AbPath.jinit_AbPath(Self.create(append, key, hashMap_l), StringUtil_S.getInstance().EMPTY_STRING)
    End Method
    

    Method get:String(key:String, hashMap_l:HashMap)
        Return Self.create(Self.EMPTY_STRING_StoreFront, key, hashMap_l)
    End Method
    

    Method create:String(append:String, key:String, hashMap_l:HashMap)
        Local path:String = String(hashMap_l.get(key))
        If StringValidationUtil_S.getInstance().isEmpty(path) Then
            Return Self.EMPTY_STRING_StoreFront
        Else
            If Self.isColumn(path) Then
                Return (String(hashMap_l.get(path)) + append)
            Else
                Return path
            End If
        End If
        Return ""
    End Method
    

    Method getFormData(storeHashMap:HashMap)
        Local storeFrontData_l:StoreFrontData = StoreFrontData_S.getInstance()
        Self.name_StoreFront = String(storeHashMap.get(storeFrontData_l.NAME))
        Self.basketName_StoreFront = String(storeHashMap.get(storeFrontData_l.NAME))
        Self.homeHostName_StoreFront = String(storeHashMap.get(storeFrontData_l.HOMEHOSTNAME))
        Self.homeHostNamePath_StoreFront = Self.createPath(storeFrontData_l.HOMEHOSTNAMEPATH, storeHashMap)
        Self.hostName_StoreFront = String(storeHashMap.get(storeFrontData_l.HOSTNAME))
        Self.hostNamePath_StoreFront = Self.createPath(storeFrontData_l.HOSTNAMEPATH, storeHashMap)
        Self.testHomeHostName_StoreFront = String(storeHashMap.get(storeFrontData_l.TESTHOMEHOSTNAME))
        Self.testHomeHostNamePath_StoreFront = Self.createPath(storeFrontData_l.TESTHOMEHOSTNAMEPATH, storeHashMap)
        Self.testHostName_StoreFront = String(storeHashMap.get(storeFrontData_l.TESTHOSTNAME))
        Self.testHostNamePath_StoreFront = Self.createPath(storeFrontData_l.TESTHOSTNAMEPATH, storeHashMap)
        Self.imagePath_StoreFront = Self.createPath(StoreFront_S.jc().RESOURCES, storeFrontData_l.IMAGEPATH, storeHashMap)
        Self.staticPath_StoreFront = Self.createPath(" Products" + AbPathData_S.getInstance().SEPARATOR, storeFrontData_l.STATICPATH, storeHashMap)
        Self.categoryPath_StoreFront = Self.createPath(StoreFront_S.jc().RESOURCES, storeFrontData_l.CATEGORYPATH, storeHashMap)
        Self.inventoryControl_StoreFront = String(storeHashMap.get(storeFrontData_l.INVENTORYCONTROL))
        Self.subStores_StoreFront = String(storeHashMap.get(storeFrontData_l.SUBSTORES))
        Self.tagLocation_StoreFront = String(storeHashMap.get(storeFrontData_l.TAGLOCATION))
        Self.packageLocation_StoreFront = String(storeHashMap.get(storeFrontData_l.PACKAGELOCATION))
        Self.ftp_StoreFront = String(storeHashMap.get(storeFrontData_l.FTP))
        Self.ftpPath_StoreFront = Self.createPath(storeFrontData_l.FTPPATH, storeHashMap)
        Self.ftpUserName_StoreFront = String(storeHashMap.get(storeFrontData_l.FTPUSERNAME))
        Self.ftpPassword_StoreFront = String(storeHashMap.get(storeFrontData_l.FTPPASSWORD))
        Self.testFtp_StoreFront = String(storeHashMap.get(storeFrontData_l.TESTFTP))
        Self.testFtpPath_StoreFront = Self.createPath(storeFrontData_l.TESTFTPPATH, storeHashMap)
        Self.testFtpUserName_StoreFront = String(storeHashMap.get(storeFrontData_l.TESTFTPUSERNAME))
        Self.testFtpPassword_StoreFront = String(storeHashMap.get(storeFrontData_l.TESTFTPPASSWORD))
        Self.timeCreated_StoreFront = String(storeHashMap.get(EntryData_S.getInstance().TIMECREATED))
        Self.lastModified_StoreFront = String(storeHashMap.get(EntryData_S.getInstance().LASTMODIFIED))
    End Method
    

    Method isNameValid:JBoolean()
        If (Not StringValidationUtil_S.getInstance().isValidRequired(Self.name_StoreFront, Self.MINSTORENAMELENGTH_StoreFront, Self.MAXCHAR_StoreFront)) Then
            Return JBoolean_S.jc().FALSE_
        Else
            Local isEscapedCharactersContained:Int = False
            Local storeNameEscaped:String = StringEscapeUtils_S.escapeHtml3(Self.name_StoreFront)
            If (Self.name_StoreFront).Compare(storeNameEscaped) <> 0 Then
                isEscapedCharactersContained = True
            End If
            Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
            Local isSpacesContained:Int = False
            If stringValidationUtil_l.containsSpaces(Self.name_StoreFront) Then
                isSpacesContained = True
            End If
            If isSpacesContained Or isEscapedCharactersContained Then
                Local hashMap_l:HashMap = SpecialCharacterUtil_S.getHashMap()
                hashMap_l.put([String(CommonSeps_S.getInstance().SPACE)], Self.ONE_EMPTY_STRING_ARRAY_StoreFront)
                Self.name_StoreFront = New Replace.jinit_Replace(hashMap_l).all(Self.name_StoreFront)
            End If
        End If
        Return JBoolean_S.jc().TRUE_
    End Method
    

    Method isValid:JBoolean()
        Local valid:JBoolean = JBoolean_S.jc().TRUE_
        valid = Self.isNameValid()
        Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
        If (Not stringValidationUtil_l.isValidRequired(Self.basketName_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
            valid = JBoolean_S.jc().FALSE_
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.homeHostName_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
            valid = JBoolean_S.jc().FALSE_
        End If
        If (Not stringValidationUtil_l.isValidNotRequired(Self.homeHostNamePath_StoreFront.toString(), Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
            valid = JBoolean_S.jc().FALSE_
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.hostName_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
            valid = JBoolean_S.jc().FALSE_
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.hostNamePath_StoreFront.toString(), Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
            valid = JBoolean_S.jc().FALSE_
        End If
        If (Not stringValidationUtil_l.isValidNotRequired(Self.testHomeHostName_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
            valid = JBoolean_S.jc().FALSE_
        End If
        If (Not stringValidationUtil_l.isValidNotRequired(Self.testHomeHostNamePath_StoreFront.toString(), Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
            valid = JBoolean_S.jc().FALSE_
        End If
        If (Not stringValidationUtil_l.isValidNotRequired(Self.testHostName_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
            valid = JBoolean_S.jc().FALSE_
        End If
        If (Not stringValidationUtil_l.isValidNotRequired(Self.testHostNamePath_StoreFront.toString(), Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
            valid = JBoolean_S.jc().FALSE_
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.imagePath_StoreFront.toString(), Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
            valid = JBoolean_S.jc().FALSE_
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.staticPath_StoreFront.toString(), Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
            valid = JBoolean_S.jc().FALSE_
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.categoryPath_StoreFront.toString(), Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
            valid = JBoolean_S.jc().FALSE_
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.inventoryControl_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
            valid = JBoolean_S.jc().FALSE_
        End If
        If (Not stringValidationUtil_l.isValidNotRequired(Self.subStores_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
            valid = JBoolean_S.jc().FALSE_
        End If
        If (Not stringValidationUtil_l.isValidNotRequired(Self.tagLocation_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
            valid = JBoolean_S.jc().FALSE_
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.packageLocation_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
            valid = JBoolean_S.jc().FALSE_
        End If
        If (Not stringValidationUtil_l.isValidNotRequired(Self.ftp_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
            valid = JBoolean_S.jc().FALSE_
        End If
        If (Not stringValidationUtil_l.isValidNotRequired(Self.ftpPath_StoreFront.toString(), Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
            valid = JBoolean_S.jc().FALSE_
        End If
        If (Not stringValidationUtil_l.isValidNotRequired(Self.ftpUserName_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
            valid = JBoolean_S.jc().FALSE_
        End If
        If (Not stringValidationUtil_l.isValidNotRequired(Self.ftpPassword_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
            valid = JBoolean_S.jc().FALSE_
        End If
        If (Not stringValidationUtil_l.isValidNotRequired(Self.testFtp_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
            valid = JBoolean_S.jc().FALSE_
        End If
        If (Not stringValidationUtil_l.isValidNotRequired(Self.testFtpPath_StoreFront.toString(), Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
            valid = JBoolean_S.jc().FALSE_
        End If
        If (Not stringValidationUtil_l.isValidNotRequired(Self.testFtpUserName_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
            valid = JBoolean_S.jc().FALSE_
        End If
        If (Not stringValidationUtil_l.isValidNotRequired(Self.testFtpPassword_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
            valid = JBoolean_S.jc().FALSE_
        End If
        If valid.booleanValue() = True Then
            Return JBoolean_S.jc().TRUE_
        Else
            Return JBoolean_S.jc().FALSE_
        End If
        Return Null
    End Method
    

    Method nameValidationInfo:String()
        Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
        If (Not stringValidationUtil_l.isValidRequired(Self.name_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Name is invalid. Must be < ")
            stringBuffer.appendint(Self.MAXCHAR_StoreFront)
            stringBuffer.append(" and > 0 characters.<br>")
            Return stringBuffer.toString()
        End If
        Return Self.EMPTY_STRING_StoreFront
    End Method
    

    Method validationInfo:String()
        Try
            Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(Self.nameValidationInfo())
            If (Not stringValidationUtil_l.isValidRequired(Self.basketName_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
                stringBuffer.append("Basket name is invalid. Must be < ")
                stringBuffer.appendint(Self.MAXCHAR_StoreFront)
                stringBuffer.append(" and > 0 characters.<br>")
            End If
            If (Not stringValidationUtil_l.isValidRequired(Self.homeHostName_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
                stringBuffer.append("Home host name is invalid. Must be < ")
                stringBuffer.appendint(Self.MAXCHAR_StoreFront)
                stringBuffer.append(" and > 0 characters.<br>")
            End If
            If (Not stringValidationUtil_l.isValidNotRequired(Self.homeHostNamePath_StoreFront.toString(), Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
                stringBuffer.append("Home host name path is invalid. Must be < ")
                stringBuffer.appendint(Self.MAXCHAR_StoreFront)
                stringBuffer.append(" and > 0 characters.<br>")
            End If
            If (Not stringValidationUtil_l.isValidRequired(Self.hostName_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
                stringBuffer.append("Host name is invalid. Must be < ")
                stringBuffer.appendint(Self.MAXCHAR_StoreFront)
                stringBuffer.append(" and > 0 characters.<br>")
            End If
            If (Not stringValidationUtil_l.isValidRequired(Self.hostNamePath_StoreFront.toString(), Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
                stringBuffer.append("Host name path is invalid. Must be < ")
                stringBuffer.appendint(Self.MAXCHAR_StoreFront)
                stringBuffer.append(" and > 0 characters.<br>")
            End If
            If (Not stringValidationUtil_l.isValidNotRequired(Self.testHomeHostName_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
                stringBuffer.append(("Test home host name is invalid. Must be < " + String(Self.MAXCHAR_StoreFront)) + " and > 0 characters.<br>")
            End If
            If (Not stringValidationUtil_l.isValidNotRequired(Self.testHomeHostNamePath_StoreFront.toString(), Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
                stringBuffer.append(("Test home host name path is invalid. Must be < " + String(Self.MAXCHAR_StoreFront)) + " and > 0 characters.<br>")
            End If
            If (Not stringValidationUtil_l.isValidNotRequired(Self.testHostName_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
                stringBuffer.append(("Test host name is invalid. Must be < " + String(Self.MAXCHAR_StoreFront)) + " and > 0 characters.<br>")
            End If
            If (Not stringValidationUtil_l.isValidNotRequired(Self.testHostNamePath_StoreFront.toString(), Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
                stringBuffer.append(("Test host name path is invalid. Must be < " + String(Self.MAXCHAR_StoreFront)) + " and > 0 characters.<br>")
            End If
            If (Not stringValidationUtil_l.isValidRequired(Self.imagePath_StoreFront.toString(), Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
                stringBuffer.append(("Image path is invalid. Must be < " + String(Self.MAXCHAR_StoreFront)) + " and > 0 characters.<br>")
            End If
            If (Not stringValidationUtil_l.isValidRequired(Self.staticPath_StoreFront.toString(), Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
                stringBuffer.append(("Static path is invalid. Must be < " + String(Self.MAXCHAR_StoreFront)) + " and > 0 characters.<br>")
            End If
            If (Not stringValidationUtil_l.isValidRequired(Self.categoryPath_StoreFront.toString(), Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
                stringBuffer.append(("Category path is invalid. Must be < " + String(Self.MAXCHAR_StoreFront)) + " and > 0 characters.<br>")
            End If
            If (Not stringValidationUtil_l.isValidRequired(Self.inventoryControl_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
                stringBuffer.append(("Inventory control is invalid. Must be < " + String(Self.MAXCHAR_StoreFront)) + " and > 0 characters.<br>")
            End If
            If (Not stringValidationUtil_l.isValidNotRequired(Self.subStores_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
                stringBuffer.append(("Sub stores is invalid. Must be < " + String(Self.MAXCHAR_StoreFront)) + " and > 0 characters.<br>")
            End If
            If (Not stringValidationUtil_l.isValidNotRequired(Self.tagLocation_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
                stringBuffer.append(("Tag location is invalid. Must be < " + String(Self.MAXCHAR_StoreFront)) + " and > 0 characters.<br>")
            End If
            If (Not stringValidationUtil_l.isValidRequired(Self.packageLocation_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
                stringBuffer.append(("Package location is invalid. Must be < " + String(Self.MAXCHAR_StoreFront)) + " and > 0 characters.<br>")
            End If
            If (Not stringValidationUtil_l.isValidNotRequired(Self.ftp_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
                stringBuffer.append(("Ftp is invalid. Must be < " + String(Self.MAXCHAR_StoreFront)) + " and > 0 characters.<br>")
            End If
            If (Not stringValidationUtil_l.isValidNotRequired(Self.ftpPath_StoreFront.toString(), Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
                stringBuffer.append(("Ftp path is invalid. Must be < " + String(Self.MAXCHAR_StoreFront)) + " and > 0 characters.<br>")
            End If
            If (Not stringValidationUtil_l.isValidNotRequired(Self.ftpUserName_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
                stringBuffer.append(("Ftp username is invalid. Must be < " + String(Self.MAXCHAR_StoreFront)) + " and > 0 characters.<br>")
            End If
            If (Not stringValidationUtil_l.isValidNotRequired(Self.ftpPassword_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
                stringBuffer.append(("Ftp password is invalid. Must be < " + String(Self.MAXCHAR_StoreFront)) + " and > 0 characters.<br>")
            End If
            If (Not stringValidationUtil_l.isValidNotRequired(Self.testFtp_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
                stringBuffer.append(("Test ftp is invalid. Must be < " + String(Self.MAXCHAR_StoreFront)) + " and > 0 characters.<br>")
            End If
            If (Not stringValidationUtil_l.isValidNotRequired(Self.testFtpPath_StoreFront.toString(), Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
                stringBuffer.append(("Test ftp Path is invalid. Must be < " + String(Self.MAXCHAR_StoreFront)) + " and > 0 characters.<br>")
            End If
            If (Not stringValidationUtil_l.isValidNotRequired(Self.testFtpUserName_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
                stringBuffer.append(("Test ftp username is invalid. Must be < " + String(Self.MAXCHAR_StoreFront)) + " and > 0 characters.<br>")
            End If
            If (Not stringValidationUtil_l.isValidNotRequired(Self.testFtpPassword_StoreFront, Self.MINCHAR_StoreFront, Self.MAXCHAR_StoreFront)) Then
                stringBuffer.append(("Test ftp password is invalid. Must be < " + String(Self.MAXCHAR_StoreFront)) + " and > 0 characters.<br>")
            End If
            Return stringBuffer.toString()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put("Failed to generate validation error info", Self, "validationInfo()", e)
            End If
            Return "Error Validating Form"
        End Try
        Return ""
    End Method
    

    Method getTestHtmlPath:String()
        Return (JR.str(URLGLOBALS_S.getTestHtmlPath()) + Self.getCurrentHostNamePath())
    End Method
    

    Method getCurrentHostName:String()
        Local location:String = Self.EMPTY_STRING_StoreFront
        If URLGLOBALS_S.isTestingMode() Then
            location = Self.getTestHostName()
        Else
            location = Self.getHostName()
        End If
        Return location
    End Method
    

    Method getCurrentHostNamePath:String()
        Local location:String = Self.EMPTY_STRING_StoreFront
        If URLGLOBALS_S.isTestingMode() Then
            location = Self.getTestHostNamePath()
        Else
            location = Self.getHostNamePath()
        End If
        Return location
    End Method
    

    Method getCurrentHomeHostName:String()
        Local location:String = Self.EMPTY_STRING_StoreFront
        If URLGLOBALS_S.isTestingMode() Then
            location = Self.getTestHomeHostName()
        Else
            location = Self.getHomeHostName()
        End If
        Return location
    End Method
    

    Method getCurrentHomeHostNamePath:String()
        Local location:String = Self.EMPTY_STRING_StoreFront
        If URLGLOBALS_S.isTestingMode() Then
            location = Self.getTestHomeHostNamePath()
        Else
            location = Self.getHomeHostNamePath()
        End If
        Return location
    End Method
    

    Method getName:String()
        Return Self.name_StoreFront
    End Method
    

    Method getBasketName:String()
        Return Self.basketName_StoreFront
    End Method
    

    Method getHomeHostName:String()
        Return Self.homeHostName_StoreFront
    End Method
    

    Method getHomeHostNamePath:String()
        Return Self.homeHostNamePath_StoreFront.toString()
    End Method
    

    Method getHostName:String()
        Return Self.hostName_StoreFront
    End Method
    

    Method getHostNamePath:String()
        Return Self.hostNamePath_StoreFront.toString()
    End Method
    

    Method getTestHomeHostName:String()
        Return Self.testHomeHostName_StoreFront
    End Method
    

    Method getTestHomeHostNamePath:String()
        Return Self.testHomeHostNamePath_StoreFront.toString()
    End Method
    

    Method getTestHostName:String()
        Return Self.testHostName_StoreFront
    End Method
    

    Method getTestHostNamePath:String()
        Return Self.testHostNamePath_StoreFront.toString()
    End Method
    

    Method getStaticPath:String()
        Return Self.staticPath_StoreFront.toString()
    End Method
    

    Method getCategoryPath:String()
        Return Self.categoryPath_StoreFront.toString()
    End Method
    

    Method getInventoryControl:String()
        Return Self.inventoryControl_StoreFront
    End Method
    

    Method getSubStores:BasicArrayList()
        Try
            Local tokenizer_l:Tokenizer = New Tokenizer.jinit_Tokenizer(CommonSeps_S.getInstance().SEMICOLON)
            Local subStoreVector:BasicArrayList = tokenizer_l.getTokensFromString(Self.subStores_StoreFront, New BasicArrayListD.jinit_BasicArrayListD())
            Return subStoreVector
        Catch e:Exception
            Throw e
        End Try
        Return Null
    End Method
    

    Method getTagLocation:String()
        Return Self.tagLocation_StoreFront
    End Method
    

    Method getPackageLocation:String()
        Return Self.packageLocation_StoreFront
    End Method
    

    Method getFtp:String()
        Return Self.ftp_StoreFront
    End Method
    

    Method getFtpUserName:String()
        Return Self.ftpUserName_StoreFront
    End Method
    

    Method getFtpPassword:String()
        Return Self.ftpPassword_StoreFront
    End Method
    

    Method getTestFtp:String()
        Return Self.testFtp_StoreFront
    End Method
    

    Method getTestFtpUserName:String()
        Return Self.testFtpUserName_StoreFront
    End Method
    

    Method getTestFtpPassword:String()
        Return Self.testFtpPassword_StoreFront
    End Method
    

    Method getFtpPath:String()
        Return Self.ftpPath_StoreFront.toString()
    End Method
    

    Method getTestFtpPath:String()
        Return Self.testFtpPath_StoreFront.toString()
    End Method
    

    Method getTimeCreated:String()
        Return Self.timeCreated_StoreFront
    End Method
    

    Method getLastModified:String()
        Return Self.lastModified_StoreFront
    End Method
    

    Method setName(value:String)
        Self.name_StoreFront = value
    End Method
    

    Method setBasketName(value:String)
        Self.basketName_StoreFront = value
    End Method
    

    Method setHomeHostName(value:String)
        Self.homeHostName_StoreFront = value
    End Method
    

    Method setHomeHostNamePath(value:String)
        Self.homeHostNamePath_StoreFront = New AbPath.jinit_AbPath(value, StringUtil_S.getInstance().EMPTY_STRING)
    End Method
    

    Method setHostName(value:String)
        Self.hostName_StoreFront = value
    End Method
    

    Method setHostNamePath(value:String)
        Self.hostNamePath_StoreFront = New AbPath.jinit_AbPath(value, StringUtil_S.getInstance().EMPTY_STRING)
    End Method
    

    Method setTestHomeHostName(value:String)
        Self.testHomeHostName_StoreFront = value
    End Method
    

    Method setTestHomeHostNamePath(value:String)
        Self.testHomeHostNamePath_StoreFront = New AbPath.jinit_AbPath(value, StringUtil_S.getInstance().EMPTY_STRING)
    End Method
    

    Method setTestHostName(value:String)
        Self.testHostName_StoreFront = value
    End Method
    

    Method setTestHostNamePath(value:String)
        Self.testHostNamePath_StoreFront = New AbPath.jinit_AbPath(value, StringUtil_S.getInstance().EMPTY_STRING)
    End Method
    

    Method setImagePath(value:String)
        Self.imagePath_StoreFront = New AbPath.jinit_AbPath(value, StringUtil_S.getInstance().EMPTY_STRING)
    End Method
    

    Method setStaticPath(value:String)
        Self.staticPath_StoreFront = New AbPath.jinit_AbPath(value, StringUtil_S.getInstance().EMPTY_STRING)
    End Method
    

    Method setCategoryPath(value:String)
        Self.categoryPath_StoreFront = New AbPath.jinit_AbPath(value, StringUtil_S.getInstance().EMPTY_STRING)
    End Method
    

    Method setSubStores(value:String)
        Self.subStores_StoreFront = value
    End Method
    

    Method setTagLocation(value:String)
        Self.tagLocation_StoreFront = value
    End Method
    

    Method setPackageLocation(value:String)
        Self.packageLocation_StoreFront = value
    End Method
    

    Method setInventoryControl(value:String)
        Self.inventoryControl_StoreFront = value
    End Method
    

    Method getPackageLocation(value:String)
        Self.packageLocation_StoreFront = value
    End Method
    

    Method setFtp(value:String)
        Self.ftp_StoreFront = value
    End Method
    

    Method setFtpUserName(value:String)
        Self.ftpUserName_StoreFront = value
    End Method
    

    Method setFtpPassword(value:String)
        Self.ftpPassword_StoreFront = value
    End Method
    

    Method setTestFtp(value:String)
        Self.testFtp_StoreFront = value
    End Method
    

    Method setTestFtpUserName(value:String)
        Self.testFtpUserName_StoreFront = value
    End Method
    

    Method setTestFtpPassword(value:String)
        Self.testFtpPassword_StoreFront = value
    End Method
    

    Method setTimeCreated(value:String)
        Self.timeCreated_StoreFront = value
    End Method
    

    Method setLastModified(value:String)
        Self.lastModified_StoreFront = value
    End Method
    

    Method setFtpPath(value:String)
        Self.ftpPath_StoreFront = New AbPath.jinit_AbPath(value, StringUtil_S.getInstance().EMPTY_STRING)
    End Method
    

    Method setTestFtpPath(value:String)
        Self.testFtpPath_StoreFront = New AbPath.jinit_AbPath(value, StringUtil_S.getInstance().EMPTY_STRING)
    End Method
    

    Method createDirectories:Int()
        Local storeAbPath:AbPath = New AbPath.jinit_AbPath(URLGLOBALS_S.getWebappPath() + Self.getCurrentHomeHostNamePath(), StringUtil_S.getInstance().EMPTY_STRING)
        If (Not Self.directory_StoreFront_t.create(storeAbPath)) Then
            Return False
        End If
        If (Not Self.directory_StoreFront_t.create(New AbPath.jinit_AbPath(JR.str(storeAbPath) + Self.getCategoryPath(), StringUtil_S.getInstance().EMPTY_STRING))) Then
            Return False
        End If
        If (Not Self.directory_StoreFront_t.create(New AbPath.jinit_AbPath(JR.str(storeAbPath) + Self.getStaticPath(), StringUtil_S.getInstance().EMPTY_STRING))) Then
            Return False
        End If
        Return True
    End Method
    

    Method install(current:Int, total:Int)
        Try
            If (Not Self.createDirectories()) Then
                Throw New Exception.jinit_Exception("Unable to create store directories")
            End If
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.delete_(0, stringBuffer.length())
            stringBuffer.append(URLGLOBALS_S.getMainPath())
            stringBuffer.append(FREEBLISKET_PATH_GLOBALS_S.getInstance().XSLPATH)
            Local viewPath:String = stringBuffer.toString()
            stringBuffer.delete_(0, stringBuffer.length())
            stringBuffer.append(viewPath)
            stringBuffer.append(FREEBLISKET_PATH_GLOBALS_S.getInstance().INSTALLPATH)
            Local fromDirectoryAbPath:AbPath = New AbPath.jinit_AbPath(stringBuffer.toString(), StringUtil_S.getInstance().EMPTY_STRING)
            stringBuffer.delete_(0, stringBuffer.length())
            stringBuffer.append(viewPath)
            stringBuffer.append("special")
            stringBuffer.append(AbPathData_S.getInstance().SEPARATOR)
            Local fromSpecialDirectoryAbPath:AbPath = New AbPath.jinit_AbPath(stringBuffer.toString(), StringUtil_S.getInstance().EMPTY_STRING)
            stringBuffer.delete_(0, stringBuffer.length())
            stringBuffer.append(viewPath)
            stringBuffer.append(Self.getName())
            stringBuffer.append(AbPathData_S.getInstance().SEPARATOR)
            Local toDirectoryAbPath:AbPath = New AbPath.jinit_AbPath(stringBuffer.toString(), StringUtil_S.getInstance().EMPTY_STRING)
            If current = 0 Then
                If (Not Self.directory_StoreFront_t.create(toDirectoryAbPath)) Then
                    Throw New Exception.jinit_Exception("Unable to create store view directory: " + toDirectoryAbPath.toString())
                End If
            End If
            Local viewTotal:Int = (total * 85) / 100
            Local installTotal:Int = (total * 93) / 100
            If current < viewTotal Then
                Local file:AbFile = AbFile_S.createAbFileFromAbPath(fromSpecialDirectoryAbPath)
                If file.isDirectory() Then
                    Local halfViewTotal:Int = viewTotal / 2
                    If current < halfViewTotal Then
                        Self.installViews(fromSpecialDirectoryAbPath, toDirectoryAbPath, current, halfViewTotal)
                    ElseIf current < viewTotal Then
                        Self.installViews(fromDirectoryAbPath, toDirectoryAbPath, current - halfViewTotal, viewTotal - halfViewTotal)
                    End If
                Else
                    Self.installViews(fromDirectoryAbPath, toDirectoryAbPath, current, viewTotal)
                End If
            ElseIf current < installTotal Then
                Self.installResources(fromDirectoryAbPath, current - viewTotal, installTotal - viewTotal)
            Else
                Self.installMedia(fromDirectoryAbPath, current - installTotal, total - installTotal)
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "install()", e)
            End If
            Throw e
        End Try
    End Method
    

    Method installViews(fromDirectoryAbPath:AbPath, toDirectoryAbPath:AbPath, current:Int, total:Int)
        FileUtil_S.getInstance().copyDirectoryPortion(fromDirectoryAbPath, toDirectoryAbPath, True, False, current, total)
    End Method
    

    Method installResources(fromDirectoryAbPath:AbPath, current:Int, total:Int)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(fromDirectoryAbPath.toString())
        stringBuffer.append(AbPathData_S.getInstance().SEPARATOR)
        stringBuffer.append("Resources")
        stringBuffer.append(AbPathData_S.getInstance().SEPARATOR)
        Local installCategoryAbPath:AbPath = New AbPath.jinit_AbPath(stringBuffer.toString(), StringUtil_S.getInstance().EMPTY_STRING)
        stringBuffer.delete_(0, stringBuffer.length())
        stringBuffer.append(URLGLOBALS_S.getMainPath())
        stringBuffer.append(Self.getCurrentHomeHostNamePath())
        stringBuffer.append(AbPathData_S.getInstance().SEPARATOR)
        stringBuffer.append(Self.getCategoryPath())
        Local categoryAbPath:AbPath = New AbPath.jinit_AbPath(stringBuffer.toString(), StringUtil_S.getInstance().EMPTY_STRING)
        FileUtil_S.getInstance().copyDirectoryPortion(installCategoryAbPath, categoryAbPath, True, False, current, total)
    End Method
    

    Method installMedia(fromDirectoryAbPath:AbPath, current:Int, total:Int)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(fromDirectoryAbPath.toString())
        stringBuffer.append(AbPathData_S.getInstance().SEPARATOR)
        stringBuffer.append(FREEBLISKET_PATH_GLOBALS_S.getInstance().TEMPLATEPATH)
        stringBuffer.append("images")
        stringBuffer.append(AbPathData_S.getInstance().SEPARATOR)
        Local viewStoreImagesDirectoryAbPath:AbPath = New AbPath.jinit_AbPath(stringBuffer.toString(), StringUtil_S.getInstance().EMPTY_STRING)
        Local storeAbPath:AbPath = New AbPath.jinit_AbPath(URLGLOBALS_S.getWebappPath() + Self.getCurrentHomeHostNamePath(), StringUtil_S.getInstance().EMPTY_STRING)
        FileUtil_S.getInstance().copyDirectoryPortion(viewStoreImagesDirectoryAbPath, storeAbPath, True, False, current, total)
    End Method
    

    Method toVector:BasicArrayList()
        Local dataVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        dataVector.add(Self.name_StoreFront)
        dataVector.add(Self.homeHostName_StoreFront)
        dataVector.add(Self.homeHostNamePath_StoreFront.toString())
        dataVector.add(Self.hostName_StoreFront)
        dataVector.add(Self.hostNamePath_StoreFront.toString())
        dataVector.add(Self.testHomeHostName_StoreFront)
        dataVector.add(Self.testHomeHostNamePath_StoreFront.toString())
        dataVector.add(Self.testHostName_StoreFront)
        dataVector.add(Self.testHostNamePath_StoreFront.toString())
        dataVector.add(Self.imagePath_StoreFront.toString())
        dataVector.add(Self.staticPath_StoreFront.toString())
        dataVector.add(Self.categoryPath_StoreFront.toString())
        dataVector.add(Self.inventoryControl_StoreFront)
        Local contextConfigurationDomDocumentMapping_l:ContextConfigurationDomDocumentMapping = New ContextConfigurationDomDocumentMapping.jinit_ContextConfigurationDomDocumentMapping(Self.getContextConfigurationInterface())
        dataVector.add(contextConfigurationDomDocumentMapping_l.toDomDocumentString())
        dataVector.add(Self.subStores_StoreFront)
        dataVector.add(Self.tagLocation_StoreFront)
        dataVector.add(Self.packageLocation_StoreFront)
        dataVector.add(Self.ftp_StoreFront)
        dataVector.add(Self.ftpPath_StoreFront.toString())
        dataVector.add(Self.ftpUserName_StoreFront)
        dataVector.add(Self.ftpPassword_StoreFront)
        dataVector.add(Self.testFtp_StoreFront)
        dataVector.add(Self.testFtpPath_StoreFront.toString())
        dataVector.add(Self.testFtpUserName_StoreFront)
        dataVector.add(Self.testFtpPassword_StoreFront)
        Local calendar_l:Calendar = Calendar_S.getInstance()
        Local time:String = JR.newString(New JLong.jinit_JLong(calendar_l.getTimeInMillis()).toString())
        dataVector.add(time)
        dataVector.add(time)
        Return dataVector
    End Method
    

    Method toHashMap:HashMap()
        Local storeFrontData_l:StoreFrontData = StoreFrontData_S.getInstance()
        Local dataHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
        dataHashMap.put(storeFrontData_l.NAME, Self.name_StoreFront)
        dataHashMap.put(storeFrontData_l.HOMEHOSTNAME, Self.homeHostName_StoreFront)
        dataHashMap.put(storeFrontData_l.HOMEHOSTNAMEPATH, Self.homeHostNamePath_StoreFront.toString())
        dataHashMap.put(storeFrontData_l.HOSTNAME, Self.hostName_StoreFront)
        dataHashMap.put(storeFrontData_l.HOSTNAMEPATH, Self.hostNamePath_StoreFront.toString())
        dataHashMap.put(storeFrontData_l.TESTHOMEHOSTNAME, Self.testHomeHostName_StoreFront)
        dataHashMap.put(storeFrontData_l.TESTHOMEHOSTNAMEPATH, Self.testHomeHostNamePath_StoreFront.toString())
        dataHashMap.put(storeFrontData_l.TESTHOSTNAME, Self.testHostName_StoreFront)
        dataHashMap.put(storeFrontData_l.TESTHOSTNAMEPATH, Self.testHostNamePath_StoreFront.toString())
        dataHashMap.put(storeFrontData_l.IMAGEPATH, Self.imagePath_StoreFront.toString())
        dataHashMap.put(storeFrontData_l.STATICPATH, Self.staticPath_StoreFront.toString())
        dataHashMap.put(storeFrontData_l.CATEGORYPATH, Self.categoryPath_StoreFront.toString())
        dataHashMap.put(storeFrontData_l.INVENTORYCONTROL, Self.inventoryControl_StoreFront)
        Local contextConfigurationDomDocumentMapping_l:ContextConfigurationDomDocumentMapping = New ContextConfigurationDomDocumentMapping.jinit_ContextConfigurationDomDocumentMapping(Self.getContextConfigurationInterface())
        dataHashMap.put(storeFrontData_l.CONFIGURATION, contextConfigurationDomDocumentMapping_l.toDomDocumentString())
        dataHashMap.put(storeFrontData_l.SUBSTORES, Self.subStores_StoreFront)
        dataHashMap.put(storeFrontData_l.TAGLOCATION, Self.tagLocation_StoreFront)
        dataHashMap.put(storeFrontData_l.PACKAGELOCATION, Self.packageLocation_StoreFront)
        dataHashMap.put(storeFrontData_l.FTP, Self.ftp_StoreFront)
        dataHashMap.put(storeFrontData_l.FTPPATH, Self.ftpPath_StoreFront.toString())
        dataHashMap.put(storeFrontData_l.FTPUSERNAME, Self.ftpUserName_StoreFront)
        dataHashMap.put(storeFrontData_l.FTPPASSWORD, Self.ftpPassword_StoreFront)
        dataHashMap.put(storeFrontData_l.TESTFTP, Self.testFtp_StoreFront)
        dataHashMap.put(storeFrontData_l.TESTFTPPATH, Self.testFtpPath_StoreFront.toString())
        dataHashMap.put(storeFrontData_l.TESTFTPUSERNAME, Self.testFtpUserName_StoreFront)
        dataHashMap.put(storeFrontData_l.TESTFTPPASSWORD, Self.testFtpPassword_StoreFront)
        Local calendar_l:Calendar = Calendar_S.getInstance()
        Local time:String = JR.newString(New JLong.jinit_JLong(calendar_l.getTimeInMillis()).toString())
        dataHashMap.put(EntryData_S.getInstance().LASTMODIFIED, time)
        Return dataHashMap
    End Method
    

    Method getKey:Object()
        Return Self.getName()
    End Method
    

    Method getContextConfigurationInterface:ContextConfigurationInterface()
        Return Self.contextConfigurationInterface_StoreFront_t
    End Method
    

    Method setContextConfigurationInterface(contextConfigurationInterface_l:ContextConfigurationInterface)
        Self.contextConfigurationInterface_StoreFront_t = contextConfigurationInterface_l
    End Method
End Type

Type StoreFront_S
    Global jinst:StoreFront_S
    Field RESOURCES:String

    Function jc:StoreFront_S()
        If jinst = Null Then
            jinst = New StoreFront_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.RESOURCES = " Resources" + AbPathData_S.getInstance().SEPARATOR
    End Method
End Type

