' Generated Code Do Not Modify
' package org.allbinary.data.tables.staticpages
' juses AbSqlBean StaticPagesEntityInterface LogUtil BasicItemData StaticPagesDbInitInfo LogConfigTypes LogConfigTypeFactory Exception BasicArrayList StdUtil HashMap StoreFrontData SearchData StringMaker CommonSeps

Type StaticPagesEntity Extends AbSqlBean Implements StaticPagesEntityInterface
    ' logUtil is the field of AbSqlBean
    Field basicItemData_t:BasicItemData
    Field TABLENAME_StaticPagesEntity:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StaticPagesEntity()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.basicItemData_t = BasicItemData_S.getInstance()
        Self.TABLENAME_StaticPagesEntity = "staticpages"
    End Method
    

    Method jinit_StaticPagesEntity:StaticPagesEntity()
        Self.jinit_AbSqlBean(New StaticPagesDbInitInfo.jinit_StaticPagesDbInitInfo())
        Self.jfields_StaticPagesEntity()
        Self.setTableName(Self.TABLENAME_StaticPagesEntity)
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
    

    Method getFile:String(store:String, keywords:String)
        Local whereHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
        whereHashMap.put(StoreFrontData_S.getInstance().NAME, store)
        whereHashMap.put(Self.basicItemData_t.KEYWORDS, keywords)
        Local file:String = Super.getField(whereHashMap, SearchData_S.jc().PAGE)
        Return file
    End Method
    

    Method delete_(keywords:String)
        Super.deleteWhere(Self.basicItemData_t.KEYWORDS, keywords)
    End Method
    

    Method dropTable:String()
        Local returnStr:String = Super.dropTable()
        Return returnStr
    End Method
    

    Method update(updatedValues:HashMap)
        Super.updateWhere(Self.basicItemData_t.KEYWORDS, String(updatedValues.get(Self.basicItemData_t.KEYWORDS)), updatedValues)
    End Method
    

    Method createTableStatement:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.CREATE_TABLE).append(Self.TABLENAME_StaticPagesEntity).append(Self.sqlStrings_t.START).append(StoreFrontData_S.getInstance().NAME).append(Self.sqlTypeStrings_t.SIXTY_CHAR_COLUMN_NOT_NULL).append(Self.basicItemData_t.KEYWORDS).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(SearchData_S.jc().PAGE).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(Self.sqlStrings_t.PRIMARY_KEY).append(StoreFrontData_S.getInstance().NAME).append(CommonSeps_S.getInstance().COMMA_SEP).append(Self.basicItemData_t.KEYWORDS).append(Self.sqlStrings_t.END_)
        Return stringBuffer.toString()
    End Method
    

    Method createTable:String()
        Return Super.createTable(Self.createTableStatement())
    End Method
End Type

Type StaticPagesEntity_S
    Global jinst:StaticPagesEntity_S

    Function jc:StaticPagesEntity_S()
        If jinst = Null Then
            jinst = New StaticPagesEntity_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

