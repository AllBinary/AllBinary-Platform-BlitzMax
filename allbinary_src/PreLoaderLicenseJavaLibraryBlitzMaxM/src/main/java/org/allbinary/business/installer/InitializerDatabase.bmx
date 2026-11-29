' Generated Code Do Not Modify
' package org.allbinary.business.installer
' juses LogUtil DynamicInitDb StringMaker StdUtil HashMap Set AbeClientInformationInterface Map InitializerData DbConnectionInfo StringUtil DatabaseConnectionInfoInterface Exception LogConfigTypes LogConfigTypeFactory CommonStrings StringValidationUtil

Type InitializerDatabase Extends JObject
    Field logUtil_t:LogUtil
    Field adminDbUserName_InitializerDatabase:String
    Field adminDbPassword_InitializerDatabase:String
    Field adminJdbcDriver_InitializerDatabase:String
    Field adminSchema_InitializerDatabase:String
    Field adminServer_InitializerDatabase:String
    Field adminPort_InitializerDatabase:String
    Field initDb_InitializerDatabase:DynamicInitDb

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InitializerDatabase()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_InitializerDatabase:InitializerDatabase(abeClientInformation:AbeClientInformationInterface, map_l:Map)
        Self.jfields_InitializerDatabase()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        Local keys:Set = map_l.keySet()
        Local keyArray:Object[] = keys.toArray()
        Local size:Int = keyArray.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local key:String = String(keyArray[index])
            Local values:String[] = String[](map_l.get(key))
            hashMap_l.put(JR.newString(key), JR.newString(values[0]))
            stringBuffer.delete_(0, stringBuffer.length())
            stringBuffer.append("key: ")
            stringBuffer.append(key)
            stringBuffer.append(" Value: ")
            stringBuffer.append(values[0])
            Self.logUtil_t.putF(stringBuffer.toString(), Self, "getFormData()")
                index :+ 1
            Wend
        End If
        Self.getFormData(abeClientInformation, hashMap_l)
        Return Self
    End Method
    

    Method jinit_InitializerDatabase:InitializerDatabase(abeClientInformation:AbeClientInformationInterface, initHashMap:HashMap)
        Self.jfields_InitializerDatabase()
        Self.getFormData(abeClientInformation, initHashMap)
        Return Self
    End Method
    

    Method getFormData(abeClientInformation:AbeClientInformationInterface, hashMap_l:HashMap)
        Try
            Local initializerData_l:InitializerData = InitializerData_S.getInstance()
            Self.setAdminDbUserName(String(hashMap_l.get(initializerData_l.DBUSER)))
            Self.setAdminDbPassword(String(hashMap_l.get(initializerData_l.DBPASSWORD)))
            Self.setAdminJdbcDriver(String(hashMap_l.get(initializerData_l.ADMINJDBCDRIVER)))
            Self.setAdminSchema(String(hashMap_l.get(initializerData_l.ADMINSCHEMA)))
            Self.setAdminServer(String(hashMap_l.get(initializerData_l.ADMINSERVER)))
            Self.setAdminPort(String(hashMap_l.get(initializerData_l.ADMINPORT)))
            Local dbConnectionInfo_l:DbConnectionInfo = New DbConnectionInfo.jinit_DbConnectionInfo()
            Local adminDbName:String = StringUtil_S.getInstance().EMPTY_STRING
            dbConnectionInfo_l.setJdbcDriver(Self.getAdminJdbcDriver())
            dbConnectionInfo_l.setName(adminDbName)
            dbConnectionInfo_l.setUserName(Self.getAdminDbUserName())
            dbConnectionInfo_l.setPassword(Self.getAdminDbPassword())
            dbConnectionInfo_l.setSchema(Self.getAdminSchema())
            dbConnectionInfo_l.setServer(Self.getAdminServer())
            dbConnectionInfo_l.setPort(Self.getAdminPort())
            Self.initDb_InitializerDatabase = New DynamicInitDb.jinit_DynamicInitDb(abeClientInformation, DatabaseConnectionInfoInterface(dbConnectionInfo_l))
        Catch e:Exception
            Self.logUtil_t.put("Unable to get form data", Self, "getFormData()", e)
        End Try
    End Method
    

    Method isJdbcDriverValid:Int(jdbcDriverClassPathString:String)
        Try
            String_S.forName(jdbcDriverClassPathString).newInstance()
            Return True
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRELOADERERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.IS_VALID, e)
            End If
            Return False
        End Try
        Return False
    End Method
    

    Method isValid:Int()
        Local isValid:Int = True
        If (Not Self.isJdbcDriverValid(Self.adminJdbcDriver_InitializerDatabase)) Then
            isValid = False
        End If
        Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
        If (Not stringValidationUtil_l.isValidRequired(Self.adminDbUserName_InitializerDatabase, InitializerDatabase_S.jc().MIN, InitializerDatabase_S.jc().MAX)) Then
            isValid = False
        End If
        If (Not stringValidationUtil_l.isValidNotRequired(Self.adminDbPassword_InitializerDatabase, InitializerDatabase_S.jc().MINPASSWORD, InitializerDatabase_S.jc().MAX)) Then
            isValid = False
        End If
        Return isValid
    End Method
    

    Method getJdbcDriverValidationInfo:String(jdbcDriver:String)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("The JDBC driver (")
        stringBuffer.append(jdbcDriver)
        stringBuffer.append(") you have provided is not valid.<br/>")
        Return stringBuffer.toString()
    End Method
    

    Method getInvalidInfo:String()
        Local isValid:Int = True
        Local isJdbcDriversValid:Int = True
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        If (Not Self.isJdbcDriverValid(Self.adminJdbcDriver_InitializerDatabase)) Then
            isJdbcDriversValid = False
            stringBuffer.append(Self.getJdbcDriverValidationInfo(Self.getAdminJdbcDriver()))
        End If
        Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
        If (Not stringValidationUtil_l.isValidRequired(Self.adminDbUserName_InitializerDatabase, InitializerDatabase_S.jc().MIN, InitializerDatabase_S.jc().MAX)) Then
            stringBuffer.append(((("Admin username should be < " + String(InitializerDatabase_S.jc().MAX)) + " and > ") + String(InitializerDatabase_S.jc().MIN)) + " characters in length.<br />")
        End If
        If (Not stringValidationUtil_l.isValidNotRequired(Self.adminDbPassword_InitializerDatabase, InitializerDatabase_S.jc().MINPASSWORD, InitializerDatabase_S.jc().MAX)) Then
            stringBuffer.append(((("Admin password should be < " + String(InitializerDatabase_S.jc().MAX)) + " and > ") + String(InitializerDatabase_S.jc().MINPASSWORD)) + " characters in length.<br />")
        End If
        If (Not isJdbcDriversValid) Then
            stringBuffer.append(InitializerData_S.getInstance().getJdbcDriverSolutionInfo())
        End If
        Return stringBuffer.toString()
    End Method
    

    Method createUsers:Int()
        Try
            Self.initDb_InitializerDatabase.addUsers()
            Return True
        Catch e:Exception
            Self.logUtil_t.put("Unable to Create Users", Self, "createUsers()", e)
            Return False
        End Try
        Return False
    End Method
    

    Method createDatabases:Int()
        Try
            Self.initDb_InitializerDatabase.addDatabases()
            Return True
        Catch e:Exception
            Self.logUtil_t.put("Unable to Create Databases", Self, "createDatabases()", e)
            Return False
        End Try
        Return False
    End Method
    

    Method createTables:Int()
        Try
            Self.initDb_InitializerDatabase.addTables()
            Return True
        Catch e:Exception
            Self.logUtil_t.put("Unable to Create Tables", Self, "createTables()", e)
            Return False
        End Try
        Return False
    End Method
    

    Method getAdminDbUserName:String()
        Return Self.adminDbUserName_InitializerDatabase
    End Method
    

    Method setAdminDbUserName(adminDbUserName:String)
        Self.adminDbUserName_InitializerDatabase = adminDbUserName
    End Method
    

    Method getAdminDbPassword:String()
        Return Self.adminDbPassword_InitializerDatabase
    End Method
    

    Method setAdminDbPassword(adminDbPassword:String)
        Self.adminDbPassword_InitializerDatabase = adminDbPassword
    End Method
    

    Method getAdminJdbcDriver:String()
        Return Self.adminJdbcDriver_InitializerDatabase
    End Method
    

    Method setAdminJdbcDriver(adminJdbcDriver:String)
        Self.adminJdbcDriver_InitializerDatabase = adminJdbcDriver
    End Method
    

    Method getAdminSchema:String()
        Return Self.adminSchema_InitializerDatabase
    End Method
    

    Method setAdminSchema(adminSchema:String)
        Self.adminSchema_InitializerDatabase = adminSchema
    End Method
    

    Method getAdminServer:String()
        Return Self.adminServer_InitializerDatabase
    End Method
    

    Method setAdminServer(adminServer:String)
        Self.adminServer_InitializerDatabase = adminServer
    End Method
    

    Method getAdminPort:String()
        Return Self.adminPort_InitializerDatabase
    End Method
    

    Method setAdminPort(adminPort:String)
        Self.adminPort_InitializerDatabase = adminPort
    End Method
End Type

Type InitializerDatabase_S
    Global jinst:InitializerDatabase_S
    Field MAXDB:Int
    Field MAX:Int
    Field MIN:Int
    Field MINPASSWORD:Int

    Function jc:InitializerDatabase_S()
        If jinst = Null Then
            jinst = New InitializerDatabase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.MAXDB = 30
        Self.MAX = 16
        Self.MIN = 4
        Self.MINPASSWORD = 0
    End Method
End Type

