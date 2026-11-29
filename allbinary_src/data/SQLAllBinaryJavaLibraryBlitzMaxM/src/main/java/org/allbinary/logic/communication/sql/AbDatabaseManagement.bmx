' Generated Code Do Not Modify
' package org.allbinary.logic.communication.sql
' juses AbSqlBean LogUtil CommonStrings StringMaker DbConnectionInfo DatabaseConnectionInfoInterface InetAddress Exception JBoolean

Type AbDatabaseManagement Extends AbSqlBean
    ' logUtil is the field of AbSqlBean
    ' commonStrings is the field of AbSqlBasic
    Field sqlCommandLog:StringMaker
    Field GRANT_ALL_AbDatabaseManagement:String
    Field DOT_STAR_AbDatabaseManagement:String
    Field TO__AbDatabaseManagement:String
    Field AT_LOCALHOST_AbDatabaseManagement:String
    Field IDENTIFIED_BY_AbDatabaseManagement:String
    Field WITH_GRANT_OPTION_AbDatabaseManagement:String
    Field FAILED_AbDatabaseManagement:String
    Field GET_HOST_NAME_AbDatabaseManagement:String
    Field METHOD_ADD_USER_AbDatabaseManagement:String
    Field METHOD_ADD_USERS:String
    Field METHOD_ADD_DB_AbDatabaseManagement:String
    Field METHOD_ADD_DATABASES:String
    Field METHOD_ADD_TABLES:String
    Field UNABLE_TO_CREATE_USER:String
    Field UNABLE_TO_CREATE_DATABASE:String
    Field UNABLE_TO_CREATE_TABLES:String
    Field ADD_TABLES_RESULTS_LABEL:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbDatabaseManagement()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.sqlCommandLog = New StringMaker.jinit_StringMaker()
        Self.GRANT_ALL_AbDatabaseManagement = "GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON "
        Self.DOT_STAR_AbDatabaseManagement = ".*"
        Self.TO__AbDatabaseManagement = " TO "
        Self.AT_LOCALHOST_AbDatabaseManagement = "@localhost"
        Self.IDENTIFIED_BY_AbDatabaseManagement = " IDENTIFIED BY '"
        Self.WITH_GRANT_OPTION_AbDatabaseManagement = "' WITH GRANT OPTION"
        Self.FAILED_AbDatabaseManagement = "Failed"
        Self.GET_HOST_NAME_AbDatabaseManagement = "getHostName()"
        Self.METHOD_ADD_USER_AbDatabaseManagement = "addUser()"
        Self.METHOD_ADD_USERS = "addUsers()"
        Self.METHOD_ADD_DB_AbDatabaseManagement = "addDb()"
        Self.METHOD_ADD_DATABASES = "addDatabases()"
        Self.METHOD_ADD_TABLES = "addTables()"
        Self.UNABLE_TO_CREATE_USER = "Unable to Create User: "
        Self.UNABLE_TO_CREATE_DATABASE = "Unable to Create Database: "
        Self.UNABLE_TO_CREATE_TABLES = "Unable to Create Tables"
        Self.ADD_TABLES_RESULTS_LABEL = "Add Table Results: "
    End Method
    

    Method jinit_AbDatabaseManagement:AbDatabaseManagement(databaseConnectionInfoInterface_l:DatabaseConnectionInfoInterface)
        Self.jinit_AbSqlBean(DbConnectionInfo(databaseConnectionInfoInterface_l))
        Self.jfields_AbDatabaseManagement()
        Return Self
    End Method
    

    Method jinit_AbDatabaseManagement:AbDatabaseManagement(connectionInfo:DbConnectionInfo)
        Self.jinit_AbSqlBean(connectionInfo)
        Self.jfields_AbDatabaseManagement()
        Return Self
    End Method
    

    Method getHostName:String()
        Try
            Local addr:InetAddress = InetAddress_S.getLocalHost()
            Return addr.getHostName()
        Catch e:Exception
            Self.logUtil_t.put(Self.FAILED_AbDatabaseManagement, Self, Self.GET_HOST_NAME_AbDatabaseManagement, e)
            Return ""
        End Try
        Return ""
    End Method
    

    Method addDbUser:Int(hostName:String, db:String, userName:String, password:String)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.GRANT_ALL_AbDatabaseManagement)
        stringBuffer.append(db)
        stringBuffer.append(Self.DOT_STAR_AbDatabaseManagement)
        stringBuffer.append(Self.TO__AbDatabaseManagement)
        stringBuffer.append(userName)
        stringBuffer.append(hostName)
        stringBuffer.append(Self.IDENTIFIED_BY_AbDatabaseManagement)
        stringBuffer.append(password)
        stringBuffer.append(Self.WITH_GRANT_OPTION_AbDatabaseManagement)
        Local sqlStatement:String = stringBuffer.toString()
        Self.sqlCommandLog.append(sqlStatement)
        Self.sqlCommandLog.append(Self.commonSeps_t.NEW_LINE)
        Super.executeSQLStatement(sqlStatement)
        Return True
    End Method
    

    Method addDbUser:Int(db:String, userName:String, password:String)
        Try
            Self.addDbUser(Self.AT_LOCALHOST_AbDatabaseManagement, db, userName, password)
            Local hostName:String = Self.getHostName()
            If hostName <> Null Then
                Self.addDbUser(hostName, db, userName, password)
            End If
            Return True
        Catch e:Exception
            Self.logUtil_t.put(Self.UNABLE_TO_CREATE_USER + userName, Self, Self.METHOD_ADD_USER_AbDatabaseManagement, e)
            Return False
        End Try
        Return False
    End Method
    

    Method addDb:JBoolean(db:String)
        Try
            Local sqlStatement:String = Self.sqlStrings_t.CREATE_DATABASE + db
            Self.sqlCommandLog.append(sqlStatement)
            Self.sqlCommandLog.append(Self.commonSeps_t.NEW_LINE)
            Super.executeSQLStatement(sqlStatement)
            Return JBoolean_S.jc().TRUE_
        Catch e:Exception
            Self.logUtil_t.put(Self.UNABLE_TO_CREATE_DATABASE + db, Self, Self.METHOD_ADD_DB_AbDatabaseManagement, e)
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
End Type

Type AbDatabaseManagement_S
    Global jinst:AbDatabaseManagement_S

    Function jc:AbDatabaseManagement_S()
        If jinst = Null Then
            jinst = New AbDatabaseManagement_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

