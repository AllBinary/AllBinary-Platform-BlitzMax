' Generated Code Do Not Modify
' package org.allbinary.data.tables.context.module.storefronts
' juses AbSqlBean StoreFrontsEntityInterface LogUtil UserDbInitInfo LogConfigTypes LogConfigTypeFactory Exception BasicArrayList StoreFrontData StdUtil HashMap StoreFront StringMaker EntryData

Type StoreFrontsEntity Extends AbSqlBean Implements StoreFrontsEntityInterface
    ' logUtil is the field of AbSqlBean
    Field tableName:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreFrontsEntity()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.tableName = "storefronts"
    End Method
    

    Method jinit_StoreFrontsEntity:StoreFrontsEntity()
        Self.jinit_AbSqlBean(New UserDbInitInfo.jinit_UserDbInitInfo())
        Self.jfields_StoreFrontsEntity()
        Self.setTableName(Self.tableName)
        Return Self
    End Method
    

    Method insert(values:BasicArrayList)
        Try
            Super.insert(values)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.commonStrings_t.SUCCESS, Self, Self.INSERT)
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, Self.INSERT, e)
            End If
        End Try
    End Method
    

    Method delete_(value:String)
        Try
            Super.deleteWhere(StoreFrontData_S.getInstance().NAME, value)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.commonStrings_t.SUCCESS, Self, Self.commonStrings_t.delete__u0)
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, Self.commonStrings_t.delete__u0, e)
            End If
        End Try
    End Method
    

    Method getStoreFrontInterface:StoreFront(name:String)
        Local keysAndValues:HashMap = StdUtil_S.getInstance().createHashMap()
        keysAndValues.put(StoreFrontData_S.getInstance().NAME, name)
        Local storeHashMap:HashMap = Super.getRow(keysAndValues)
        If storeHashMap <> Null Then
            Return New StoreFront.jinit_StoreFront(storeHashMap)
        Else
            Return New StoreFront.jinit_StoreFront()
        End If
        Return Null
    End Method
    

    Method getStoreFrontNames:BasicArrayList()
        Local storeFrontNames:BasicArrayList = Super.getColumn(StoreFrontData_S.getInstance().NAME)
        Return storeFrontNames
    End Method
    

    Method update(updatedValues:HashMap)
        Super.updateWhere(StoreFrontData_S.getInstance().NAME, String(updatedValues.get(StoreFrontData_S.getInstance().NAME)), updatedValues)
    End Method
    

    Method createTableStatement:String()
        Local storeFrontData_l:StoreFrontData = StoreFrontData_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.CREATE_TABLE)
        stringBuffer.append(Self.tableName)
        stringBuffer.append(Self.sqlStrings_t.START)
        stringBuffer.append(storeFrontData_l.NAME)
        stringBuffer.append(Self.sqlTypeStrings_t.SIXTY_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData_l.HOMEHOSTNAME)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData_l.HOMEHOSTNAMEPATH)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData_l.HOSTNAME)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData_l.HOSTNAMEPATH)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData_l.TESTHOMEHOSTNAME)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData_l.TESTHOMEHOSTNAMEPATH)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData_l.TESTHOSTNAME)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData_l.TESTHOSTNAMEPATH)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData_l.IMAGEPATH)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData_l.STATICPATH)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData_l.CATEGORYPATH)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData_l.INVENTORYCONTROL)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData_l.CONFIGURATION)
        stringBuffer.append(Self.sqlTypeStrings_t.BLOB_NOT_NULL)
        stringBuffer.append(storeFrontData_l.SUBSTORES)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData_l.TAGLOCATION)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData_l.PACKAGELOCATION)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData_l.FTP)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData_l.FTPPATH)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData_l.FTPUSERNAME)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData_l.FTPPASSWORD)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData_l.TESTFTP)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData_l.TESTFTPPATH)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData_l.TESTFTPUSERNAME)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData_l.TESTFTPPASSWORD)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(EntryData_S.getInstance().TIMECREATED)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(EntryData_S.getInstance().getInstance().LASTMODIFIED)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(Self.sqlStrings_t.PRIMARY_KEY)
        stringBuffer.append(storeFrontData_l.NAME)
        stringBuffer.append(Self.sqlStrings_t.END_)
        Return stringBuffer.toString()
    End Method
    

    Method createTable:String()
        Return Super.createTable(Self.createTableStatement())
    End Method
    

    Method dropTable:String()
        Return Super.dropTable()
    End Method
End Type

Type StoreFrontsEntity_S
    Global jinst:StoreFrontsEntity_S

    Function jc:StoreFrontsEntity_S()
        If jinst = Null Then
            jinst = New StoreFrontsEntity_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

