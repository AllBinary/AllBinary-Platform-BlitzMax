' Generated Code Do Not Modify
' package org.allbinary.data.tables.advertisement.areas
' juses AbSqlBean AdvertisementAreasEntityInterface LogUtil UserDbInitInfo EntryData LogConfigTypes LogConfigTypeFactory Exception StdUtil HashMap StoreFrontData BasicArrayList BasicArrayListD AdvertisementArea AdvertisementAreaInterface AdvertisementAreaData StringMaker AdvertisementCampaignData

Type AdvertisementAreasEntity Extends AbSqlBean Implements AdvertisementAreasEntityInterface
    ' logUtil is the field of AbSqlBean
    Field tableName:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AdvertisementAreasEntity()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.tableName = "advertisements"
    End Method
    

    Method jinit_AdvertisementAreasEntity:AdvertisementAreasEntity()
        Self.jinit_AbSqlBean(New UserDbInitInfo.jinit_UserDbInitInfo())
        Self.jfields_AdvertisementAreasEntity()
        Self.setTableName(Self.tableName)
        Return Self
    End Method
    

    Method delete_(value:String)
        Try
            Super.deleteWhere(EntryData_S.getInstance().ID, value)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.commonStrings_t.SUCCESS, Self, Self.commonStrings_t.delete__u0)
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, Self.commonStrings_t.delete__u0, e)
            End If
        End Try
    End Method
    

    Method get:BasicArrayList(storeName:String)
        Local keysAndValues:HashMap = StdUtil_S.getInstance().createHashMap()
        keysAndValues.put(StoreFrontData_S.getInstance().NAME, storeName)
        Local hashMapVector:BasicArrayList = Super.getRows(keysAndValues)
        Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local size:Int = hashMapVector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local hashMap_l:HashMap = HashMap(hashMapVector.get(index))
            If hashMap_l <> Null Then
                vector.add(AdvertisementAreaInterface(New AdvertisementArea.jinit_AdvertisementArea(hashMap_l)))
            End If
                index :+ 1
            Wend
        End If
        Return vector
    End Method
    

    Method get:AdvertisementAreaInterface(storeName:String, advertisementAreaName:String)
        Local keysAndValues:HashMap = StdUtil_S.getInstance().createHashMap()
        keysAndValues.put(StoreFrontData_S.getInstance().NAME, storeName)
        keysAndValues.put(AdvertisementAreaData_S.getInstance().NAME, advertisementAreaName)
        Local hashMap_l:HashMap = Super.getRow(keysAndValues)
        If hashMap_l <> Null Then
            Return AdvertisementAreaInterface(New AdvertisementArea.jinit_AdvertisementArea(hashMap_l))
        Else
            Return Null
        End If
        Return Null
    End Method
    

    Method createTableStatement:String()
        Local advertisementAreaData_l:AdvertisementAreaData = AdvertisementAreaData_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.CREATE_TABLE)
        stringBuffer.append(Self.getTableName())
        stringBuffer.append(Self.sqlStrings_t.START)
        stringBuffer.append(advertisementAreaData_l.NAME).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(StoreFrontData_S.getInstance().NAME).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(advertisementAreaData_l.DESCRIPTION).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(advertisementAreaData_l.CONSTRAINTS).append(Self.sqlTypeStrings_t.BLOB_NOT_NULL).append(AdvertisementCampaignData_S.getInstance().NAME).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(EntryData_S.getInstance().TIMECREATED).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData_S.getInstance().LASTMODIFIED).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(Self.sqlStrings_t.PRIMARY_KEY).append(advertisementAreaData_l.NAME).append(Self.sqlStrings_t.END_)
        Return stringBuffer.toString()
    End Method
    

    Method createTable:String()
        Local returnStr:String = Super.createTable(Self.createTableStatement())
        Return returnStr
    End Method
    

    Method update(updatedValues:HashMap)
        Super.updateWhere(AdvertisementAreaData_S.getInstance().NAME, String(updatedValues.get(AdvertisementAreaData_S.getInstance().NAME)), updatedValues)
    End Method
    

    Method dropTable:String()
        Return Super.dropTable()
    End Method
    

    Method insert(values:BasicArrayList)
        Super.insert(values)
    End Method
End Type

Type AdvertisementAreasEntity_S
    Global jinst:AdvertisementAreasEntity_S

    Function jc:AdvertisementAreasEntity_S()
        If jinst = Null Then
            jinst = New AdvertisementAreasEntity_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

