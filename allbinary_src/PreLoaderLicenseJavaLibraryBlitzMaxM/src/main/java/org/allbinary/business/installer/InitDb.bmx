' Generated Code Do Not Modify
' package org.allbinary.business.installer
' juses LicensingException DbConnectionInfo Method_ Exception JBoolean

Type InitDb Extends JObject
    Field anyType_InitDb:Object
    Field METHOD_CALL_GET_HOST_NAME_InitDb:String
    Field METHOD_CALL_ADD_USERS_InitDb:String
    Field METHOD_CALL_ADD_DATABASES_InitDb:String
    Field METHOD_CALL_ADD_TABLES_InitDb:String
    Field METHOD_CALL_TEMP_MAIN_PATH_InitDb:String
    Field METHOD_CALL_MAIN_PATH_InitDb:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InitDb()
        Self.METHOD_CALL_GET_HOST_NAME_InitDb = "getHostName"
        Self.METHOD_CALL_ADD_USERS_InitDb = "addUsers"
        Self.METHOD_CALL_ADD_DATABASES_InitDb = "addDatabases"
        Self.METHOD_CALL_ADD_TABLES_InitDb = "addTables"
        Self.METHOD_CALL_TEMP_MAIN_PATH_InitDb = "useTemporaryMainPath"
        Self.METHOD_CALL_MAIN_PATH_InitDb = "useNormalMainPath"
    End Method
    

    Method jinit_InitDb:InitDb()
        Self.jfields_InitDb()
        Return Self
    End Method
    

    Method jinit_InitDb:InitDb(dbConnectionInfo_l:DbConnectionInfo)
        Self.jfields_InitDb()
        Return Self
    End Method
    

    Method setHelper(anyType:Object)
        Self.anyType_InitDb = anyType
    End Method
    

    Method getHelper:Object()
        Return Self.anyType_InitDb
    End Method
    

    Method getHostName:String()
        Try
            Local dynamicClass:String = JR.className(Self.anyType_InitDb)
            Local method__l:Method_ = dynamicClass.getMethod(Self.METHOD_CALL_GET_HOST_NAME_InitDb, Null)
            Local result:String = String(method__l.invoke(Self.anyType_InitDb, Null))
            Return result
        Catch e:Exception
            Return ""
        End Try
        Return ""
    End Method
    

    Method addUsers:Int()
        Try
            Local dynamicClass:String = JR.className(Self.anyType_InitDb)
            Local method__l:Method_ = dynamicClass.getMethod(Self.METHOD_CALL_ADD_USERS_InitDb, Null)
            Local result:JBoolean = JBoolean(method__l.invoke(Self.anyType_InitDb, Null))
            Return result.booleanValue()
        Catch e:Exception
            Return False
        End Try
        Return False
    End Method
    

    Method addDatabases:Int()
        Try
            Local dynamicClass:String = JR.className(Self.anyType_InitDb)
            Local method__l:Method_ = dynamicClass.getMethod(Self.METHOD_CALL_ADD_DATABASES_InitDb, Null)
            Local result:JBoolean = JBoolean(method__l.invoke(Self.anyType_InitDb, Null))
            Return result.booleanValue()
        Catch e:Exception
            Return False
        End Try
        Return False
    End Method
    

    Method addTables:Int()
        Try
            Local dynamicClass:String = JR.className(Self.anyType_InitDb)
            Local method__l:Method_ = dynamicClass.getMethod(Self.METHOD_CALL_ADD_TABLES_InitDb, Null)
            Local result:JBoolean = JBoolean(method__l.invoke(Self.anyType_InitDb, Null))
            Return result.booleanValue()
        Catch e:Exception
            Return False
        End Try
        Return False
    End Method
    

    Method useTemporaryMainPath:Int()
        Try
            Local dynamicClass:String = JR.className(Self.anyType_InitDb)
            Local method__l:Method_ = dynamicClass.getMethod(Self.METHOD_CALL_TEMP_MAIN_PATH_InitDb, Null)
            Local result:JBoolean = JBoolean(method__l.invoke(Self.anyType_InitDb, Null))
            Return result.booleanValue()
        Catch e:Exception
            Return False
        End Try
        Return False
    End Method
    

    Method useNormalMainPath:Int()
        Try
            Local dynamicClass:String = JR.className(Self.anyType_InitDb)
            Local method__l:Method_ = dynamicClass.getMethod(Self.METHOD_CALL_MAIN_PATH_InitDb, Null)
            Local result:JBoolean = JBoolean(method__l.invoke(Self.anyType_InitDb, Null))
            Return result.booleanValue()
        Catch e:Exception
            Return False
        End Try
        Return False
    End Method
End Type

Type InitDb_S
    Global jinst:InitDb_S

    Function jc:InitDb_S()
        If jinst = Null Then
            jinst = New InitDb_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

