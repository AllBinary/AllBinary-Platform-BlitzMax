' Generated Code Do Not Modify
' package org.allbinary.data.tables.generator
' juses AbSqlBean IdGeneratorEntityInterface LogUtil UserDbInitInfo StringMaker StdUtil HashMap Exception JLong BasicArrayList

Type IdGeneratorEntity Extends AbSqlBean Implements IdGeneratorEntityInterface
    ' logUtil is the field of AbSqlBean
    Field tableName_IdGeneratorEntity:String
    Field tableData_IdGeneratorEntity:String
    Field NAME:String
    Field VALUE:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_IdGeneratorEntity()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.tableName_IdGeneratorEntity = "idgenerator"
        Self.NAME = "NAME"
        Self.VALUE = "VALUE"
    End Method
    

    Method jinit_IdGeneratorEntity:IdGeneratorEntity()
        Self.jinit_AbSqlBean(New UserDbInitInfo.jinit_UserDbInitInfo())
        Self.jfields_IdGeneratorEntity()
        Self.tableData_IdGeneratorEntity = New StringMaker.jinit_StringMaker().append(Self.sqlStrings_t.CREATE_TABLE).append(Self.tableName_IdGeneratorEntity).append(Self.sqlStrings_t.START).append(Self.NAME).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(Self.VALUE).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(Self.sqlStrings_t.PRIMARY_KEY).append(Self.NAME).append(Self.sqlStrings_t.END_).toString()
        Super.setTableName(Self.tableName_IdGeneratorEntity)
        Return Self
    End Method
    

    Method get:JLong(name:String)
        Local keysAndValues:HashMap = StdUtil_S.getInstance().createHashMap()
        keysAndValues.put(Self.NAME, name)
        Local hashMap_l:HashMap = Super.getRow(keysAndValues)
        If ((String(hashMap_l.get(Self.NAME)))).Compare(name) <> 0 Then
            Throw New Exception.jinit_Exception("results do not match")
        End If
        Local value:String = String(hashMap_l.get(Self.VALUE))
        Return JLong_S.parseLong(value)
    End Method
    

    Method insert(values:BasicArrayList)
        Try
            Super.insert(values)
            Self.logUtil_t.putF(Self.commonStrings_t.SUCCESS, Self, Self.INSERT)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, Self.INSERT, e)
        End Try
    End Method
    

    Method delete_(value:String)
        Try
            Super.deleteWhere(Self.NAME, value)
            Self.logUtil_t.putF(Self.commonStrings_t.SUCCESS, Self, Self.commonStrings_t.delete__u0)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, Self.commonStrings_t.delete__u0, e)
        End Try
    End Method
    

    Method update(name:String, value:JLong)
        Local map:HashMap = StdUtil_S.getInstance().createHashMap()
        map.put(Self.NAME, name)
        map.put(Self.VALUE, value.toString())
        Self.update(map)
    End Method
    

    Method update(hashMap_l:HashMap)
        Super.updateWhere(Self.NAME, String(hashMap_l.get(Self.NAME)), hashMap_l)
    End Method
    

    Method createTable:String()
        Local returnStr:String = Super.createTable(Self.tableData_IdGeneratorEntity)
        Return returnStr
    End Method
    

    Method dropTable:String()
        Return Super.dropTable()
    End Method
    

    Method deleteWhere(key:String, value:String)
        Super.deleteWhere(key, value)
    End Method
End Type

Type IdGeneratorEntity_S
    Global jinst:IdGeneratorEntity_S

    Function jc:IdGeneratorEntity_S()
        If jinst = Null Then
            jinst = New IdGeneratorEntity_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

