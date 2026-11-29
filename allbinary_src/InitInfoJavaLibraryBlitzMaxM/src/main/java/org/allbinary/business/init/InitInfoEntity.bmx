' Generated Code Do Not Modify
' package org.allbinary.business.init
' juses InitSql UserDbInitInfo StringMaker InitInfo StdUtil HashMap LogConfigTypes LogConfigTypeFactory PreLogUtil Exception BasicArrayListD BasicArrayList AbPathData

Type InitInfoEntity Extends InitSql
    Field NAME_InitInfoEntity:String
    Field NOTHING_InitInfoEntity:String
    Field tableName_InitInfoEntity:String
    Field tableData_InitInfoEntity:String
    Field NOT_IN_DB_InitInfoEntity:String
    Field METHOD_GET_InitInfoEntity:String
    Field METHOD_IS_InitInfoEntity:String
    Field METHOD_ADD_InitInfoEntity:String
    Field CREATED_SUCCESS_InitInfoEntity:String
    Field FAILED_TO_CREATE_InitInfoEntity:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InitInfoEntity()
        Self.NAME_InitInfoEntity = "InitInfoEntity"
        Self.NOTHING_InitInfoEntity = "NOTHING"
        Self.tableName_InitInfoEntity = "initdata"
        Self.NOT_IN_DB_InitInfoEntity = "Not In DB"
        Self.METHOD_GET_InitInfoEntity = "get()"
        Self.METHOD_IS_InitInfoEntity = "is()"
        Self.METHOD_ADD_InitInfoEntity = "add()"
        Self.CREATED_SUCCESS_InitInfoEntity = " Created Successfully"
        Self.FAILED_TO_CREATE_InitInfoEntity = "Failed to create "
    End Method
    

    Method jinit_InitInfoEntity:InitInfoEntity()
        Self.jinit_InitSql(New UserDbInitInfo.jinit_UserDbInitInfo())
        Self.jfields_InitInfoEntity()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.CREATE_TABLE)
        stringBuffer.append(Self.tableName_InitInfoEntity)
        stringBuffer.append(Self.sqlStrings_t.START)
        stringBuffer.append(Self.NOTHING_InitInfoEntity)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(InitInfo_S.getInstance().TESTING_u7)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(InitInfo_S.getInstance().TESTHTMLPATH_u12)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(InitInfo_S.getInstance().MAINPATH_u8)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(Self.sqlStrings_t.PRIMARY_KEY)
        stringBuffer.append(Self.NOTHING_InitInfoEntity)
        stringBuffer.append(Self.sqlStrings_t.END_)
        Self.tableData_InitInfoEntity = stringBuffer.toString()
        Self.setTable(Self.tableName_InitInfoEntity)
        Return Self
    End Method
    

    Method get:Int()
        Try
            Local keyAndValue:HashMap = StdUtil_S.getInstance().createHashMap()
            keyAndValue.put(Self.NOTHING_InitInfoEntity, Self.NOTHING_InitInfoEntity)
            Local hashMap_l:HashMap = Self.getRow(keyAndValue)
            If hashMap_l <> Null Then
                InitInfo_S.getInstance().set(hashMap_l)
                Return True
            Else
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRELOADER) Then
                    PreLogUtil_S.put(Self.NOT_IN_DB_InitInfoEntity, Self.NAME_InitInfoEntity, Self.METHOD_GET_InitInfoEntity)
                End If
                Return False
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRELOADERERROR) Then
                PreLogUtil_S.putOE(Self.commonStrings_t.EXCEPTION, Self.NAME_InitInfoEntity, Self.METHOD_GET_InitInfoEntity, e)
            End If
            Return False
        End Try
        Return False
    End Method
    

    Method is:Int()
        Try
            Local keyAndValue:HashMap = StdUtil_S.getInstance().createHashMap()
            keyAndValue.put(Self.NOTHING_InitInfoEntity, Self.NOTHING_InitInfoEntity)
            Local hashMap_l:HashMap = Self.getRow(keyAndValue)
            If hashMap_l <> Null Then
                Return True
            Else
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRELOADER) Then
                    PreLogUtil_S.put(Self.NOT_IN_DB_InitInfoEntity, Self.NAME_InitInfoEntity, Self.METHOD_IS_InitInfoEntity)
                End If
                Return False
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRELOADERERROR) Then
                PreLogUtil_S.putOE(Self.commonStrings_t.EXCEPTION, Self.NAME_InitInfoEntity, Self.METHOD_IS_InitInfoEntity, e)
            End If
            Return False
        End Try
        Return False
    End Method
    

    Method update()
        Self.updateWhere(Self.NOTHING_InitInfoEntity, Self.NOTHING_InitInfoEntity, InitInfo_S.getInstance().toHashMap())
    End Method
    

    Method add()
        Try
            Local values:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            values.add(Self.NOTHING_InitInfoEntity)
            values.add(InitInfo_S.getInstance().getTesting())
            values.add(InitInfo_S.getInstance().getTestHtmlPath())
            values.add(InitInfo_S.getInstance().getMainPath())
            Self.insert(values)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRELOADERERROR) Then
                PreLogUtil_S.putOE(Self.commonStrings_t.EXCEPTION, Self.NAME_InitInfoEntity, Self.METHOD_ADD_InitInfoEntity, e)
            End If
        End Try
    End Method
    

    Method createTable:String()
        If Super.createTable(Self.tableData_InitInfoEntity) Then
            Return (Self.tableName_InitInfoEntity + Self.CREATED_SUCCESS_InitInfoEntity)
        Else
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(Self.FAILED_TO_CREATE_InitInfoEntity)
            stringBuffer.append(Self.tableData_InitInfoEntity)
            stringBuffer.append(AbPathData_S.getInstance().EXTENSION_SEP)
            Return stringBuffer.toString()
        End If
        Return ""
    End Method
End Type

Type InitInfoEntity_S
    Global jinst:InitInfoEntity_S

    Function jc:InitInfoEntity_S()
        If jinst = Null Then
            jinst = New InitInfoEntity_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

