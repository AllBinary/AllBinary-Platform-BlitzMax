' Generated Code Do Not Modify
' package org.allbinary.logic.communication.sql
' juses LogUtil SqlConnectionPool DbConnectionInfo Connection StringUtil CommonStrings CommonSeps StdUtil SqlTypeStrings SqlStrings Statement ResultSet LogConfigTypes LogConfigTypeFactory SQLException Exception Thread ClassLoader DatabaseConnectionInfoInterface

Type AbSqlBasic Extends JObject
    Field logUtil_t:LogUtil
    Field sqlConnectionPool_AbSqlBasic_t:SqlConnectionPool
    Field databaseConnectionInfoInterface_AbSqlBasic:DbConnectionInfo
    Field connectAttemptCounter_AbSqlBasic:Int
    Field conn:Connection
    Field stringUtil_t:StringUtil
    Field commonStrings_t:CommonStrings
    Field commonSeps_t:CommonSeps
    Field stdUtil_t:StdUtil
    Field sqlTypeStrings_t:SqlTypeStrings
    Field sqlStrings_t:SqlStrings
    Field INSERT:String
    Field UPDATE:String
    Field FAILED_SQL_STATEMENT:String
    Field SUCCESS_SQL_STATEMENT:String
    Field METHOD_EXECUTED_SQL_STATEMENT_AbSqlBasic:String
    Field METHOD_CREATE_AbSqlBasic:String
    Field DATABASE_CREATED_LABEL_AbSqlBasic:String
    Field DATABASE_CREATION_FAILED_LABEL_AbSqlBasic:String
    Field SQL_CONNECTION_FAILED_AbSqlBasic:String
    Field SQL_CONNECTION_RETRYING_AbSqlBasic:String
    Field SQL_CONNECTION_RETRY_AbSqlBasic:String
    Field METHOD_CREATE_CONNECTION_AbSqlBasic:String
    Field METHOD_INITIALIZE_AbSqlBasic:String
    Field LOAD_JDBC_DRIVER_FAILED_LABEL_AbSqlBasic:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbSqlBasic()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.sqlConnectionPool_AbSqlBasic_t = SqlConnectionPool_S.getInstance()
        Self.stringUtil_t = StringUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.commonSeps_t = CommonSeps_S.getInstance()
        Self.stdUtil_t = StdUtil_S.getInstance()
        Self.sqlTypeStrings_t = SqlTypeStrings_S.getInstance()
        Self.sqlStrings_t = SqlStrings_S.getInstance()
        Self.INSERT = "insert"
        Self.UPDATE = "update"
        Self.FAILED_SQL_STATEMENT = "Failed~nSQL Statement: "
        Self.SUCCESS_SQL_STATEMENT = "Success~nSQL Statement: "
        Self.METHOD_EXECUTED_SQL_STATEMENT_AbSqlBasic = "executedSQLStatement"
        Self.METHOD_CREATE_AbSqlBasic = "create"
        Self.DATABASE_CREATED_LABEL_AbSqlBasic = "Database Created: "
        Self.DATABASE_CREATION_FAILED_LABEL_AbSqlBasic = "Database Creation Failed: "
        Self.SQL_CONNECTION_FAILED_AbSqlBasic = "SQL Connection Failed"
        Self.SQL_CONNECTION_RETRYING_AbSqlBasic = "SQL Connection Retrying"
        Self.SQL_CONNECTION_RETRY_AbSqlBasic = "SQL Connection Retry"
        Self.METHOD_CREATE_CONNECTION_AbSqlBasic = "createConnection()"
        Self.METHOD_INITIALIZE_AbSqlBasic = "initialize"
        Self.LOAD_JDBC_DRIVER_FAILED_LABEL_AbSqlBasic = "Load JDBC Driver Failed: "
    End Method
    

    Method jinit_AbSqlBasic:AbSqlBasic(databaseConnectionInfoInterface_l:DbConnectionInfo)
        Self.jfields_AbSqlBasic()
        Self.databaseConnectionInfoInterface_AbSqlBasic = databaseConnectionInfoInterface_l
        Self.connectAttemptCounter_AbSqlBasic = 0
        Self.conn = Null
        Return Self
    End Method
    

    Method executeSQLStatement:ResultSet(statement_l:String)
        Try
            Self.initialize()
            Local stmt:Statement = Self.conn.createStatement()
            stmt.execute(statement_l)
            Local rset:ResultSet = stmt.getResultSet()
            stmt.close()
            Local tempConnection:Connection = Self.conn
            Self.conn = Null
            Self.sqlConnectionPool_AbSqlBasic_t.add(Self.getDatabaseConnectionInfoInterface().getUrl(), tempConnection)
            Return rset
        Catch e:SQLException
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                Self.logUtil_t.put(Self.FAILED_SQL_STATEMENT + statement_l, Self, Self.METHOD_EXECUTED_SQL_STATEMENT_AbSqlBasic, e)
            End If
            Self.conn.close()
            Self.conn = Null
            Throw e
        End Try
        Return Null
    End Method
    

    Method create:String(databaseName:String)
        Try
            Self.executeSQLStatement(Self.sqlStrings_t.CREATE_DATABASE + databaseName)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.DATABASE_CREATED_LABEL_AbSqlBasic + databaseName, Self, Self.METHOD_CREATE_AbSqlBasic)
            End If
            Return (databaseName + Self.sqlStrings_t.CREATE_RETURN)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                Self.logUtil_t.put(Self.DATABASE_CREATION_FAILED_LABEL_AbSqlBasic + databaseName, Self, Self.METHOD_CREATE_AbSqlBasic, e)
            End If
            Return (Self.DATABASE_CREATION_FAILED_LABEL_AbSqlBasic + databaseName)
        End Try
        Return ""
    End Method
    

    Method createConnection()
        Try
            Self.conn = Self.sqlConnectionPool_AbSqlBasic_t.get(Self.getDatabaseConnectionInfoInterface().getUrl())
        Catch se:SQLException
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                Self.logUtil_t.put(Self.SQL_CONNECTION_RETRYING_AbSqlBasic, Self, Self.METHOD_CREATE_CONNECTION_AbSqlBasic, se)
            End If
            Try
                Thread_S.currentThread().sleep(2000)
                If Self.connectAttemptCounter_AbSqlBasic < 10 Then
                    Self.connectAttemptCounter_AbSqlBasic :+ 1
                    Self.initialize()
                End If
            Catch e:Exception
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                    Self.logUtil_t.put(Self.SQL_CONNECTION_RETRY_AbSqlBasic + se.getMessage(), Self, Self.METHOD_CREATE_CONNECTION_AbSqlBasic, e)
                End If
            End Try
        End Try
    End Method
    

    Method initialize()
        Try
            If 1 Then
                Try
                    Local loader:ClassLoader = Thread_S.currentThread().getContextClassLoader()
                    Local jdbcDriverClass:String = loader.loadClass(Self.getDatabaseConnectionInfoInterface().getJdbcDriver())
                    jdbcDriverClass.newInstance()
                Catch e:Exception
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                        Self.logUtil_t.put(Self.LOAD_JDBC_DRIVER_FAILED_LABEL_AbSqlBasic + Self.getDatabaseConnectionInfoInterface().getJdbcDriver(), Self, Self.METHOD_INITIALIZE_AbSqlBasic, e)
                    End If
                End Try
            End If
            Self.createConnection()
        Catch se:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                Self.logUtil_t.put(Self.SQL_CONNECTION_FAILED_AbSqlBasic, Self, Self.METHOD_INITIALIZE_AbSqlBasic, se)
            End If
        End Try
    End Method
    

    Method getDatabaseConnectionInfoInterface:DatabaseConnectionInfoInterface()
        Return Self.databaseConnectionInfoInterface_AbSqlBasic
    End Method
    

    Method setDatabaseConnectionInfoInterface(databaseConnectionInfoInterface_l:DbConnectionInfo)
        Self.databaseConnectionInfoInterface_AbSqlBasic = databaseConnectionInfoInterface_l
    End Method
End Type

Type AbSqlBasic_S
    Global jinst:AbSqlBasic_S

    Function jc:AbSqlBasic_S()
        If jinst = Null Then
            jinst = New AbSqlBasic_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

