' Generated Code Do Not Modify
' package org.allbinary.data.tables.category
' juses AbSqlBean CategoryEntityInterface LogUtil InventoryDbInitInfo CategoryFactoryInterface BasicArrayList BasicArrayListD LogConfigTypes LogConfigTypeFactory Exception Category CategoryData StringMaker HashMap

Type CategoryEntity Extends AbSqlBean Implements CategoryEntityInterface
    ' logUtil is the field of AbSqlBean
    Field tableName:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CategoryEntity()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.tableName = "categories"
    End Method
    

    Method jinit_CategoryEntity:CategoryEntity(categoryFactoryInterface_l:CategoryFactoryInterface)
        Self.jinit_AbSqlBean(New InventoryDbInitInfo.jinit_InventoryDbInitInfo())
        Self.jfields_CategoryEntity()
        Self.setTableName(Self.tableName)
        Return Self
    End Method
    

    Method jinit_CategoryEntity:CategoryEntity()
        Self.jinit_AbSqlBean(New InventoryDbInitInfo.jinit_InventoryDbInitInfo())
        Self.jfields_CategoryEntity()
        Self.setTableName(Self.tableName)
        Return Self
    End Method
    

    Method insert(category_l:Category)
        Try
            Local categoryVector:BasicArrayList = category_l.toVector()
            Local values:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            values.add(categoryVector.get(0))
            values.add(categoryVector.get(1))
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
            Super.deleteWhere(CategoryData_S.getInstance().NAME, value)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.commonStrings_t.SUCCESS, Self, Self.commonStrings_t.delete__u0)
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, Self.commonStrings_t.delete__u0, e)
            End If
        End Try
    End Method
    

    Method createTableStatement:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.CREATE_TABLE)
        stringBuffer.append(Self.tableName)
        stringBuffer.append(Self.sqlStrings_t.START)
        stringBuffer.append(CategoryData_S.getInstance().NAME)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(CategoryData_S.getInstance().LEVEL)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(Self.sqlStrings_t.PRIMARY_KEY)
        stringBuffer.append(CategoryData_S.getInstance().NAME)
        stringBuffer.append(Self.sqlStrings_t.END_)
        Return stringBuffer.toString()
    End Method
    

    Method createTable:String()
        Return Super.createTable(Self.createTableStatement())
    End Method
    

    Method update(updatedValues:HashMap)
        Super.updateWhere(CategoryData_S.getInstance().NAME, String(updatedValues.get(CategoryData_S.getInstance().NAME)), updatedValues)
    End Method
    

    Method dropTable:String()
        Return Super.dropTable()
    End Method
    

    Method insert(values:BasicArrayList)
        Super.insert(values)
    End Method
End Type

Type CategoryEntity_S
    Global jinst:CategoryEntity_S

    Function jc:CategoryEntity_S()
        If jinst = Null Then
            jinst = New CategoryEntity_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

