' Generated Code Do Not Modify
' package org.allbinary.data.tables.advertisement.campaign.internal
' juses AbSqlBean AdvertisementCampaignInternalEntityInterface LogUtil UserDbInitInfo StoreFrontData LogConfigTypes LogConfigTypeFactory Exception StdUtil HashMap BasicArrayList BasicArrayListD AdvertisementCampaign AdvertisementCampaignInterface AdvertisementCampaigns AdvertisementCampaignsInterface AdvertisementCampaignData EntryData StringMaker TimeData

Type AdvertisementCampaignInternalEntity Extends AbSqlBean Implements AdvertisementCampaignInternalEntityInterface
    ' logUtil is the field of AbSqlBean
    Field tableName:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AdvertisementCampaignInternalEntity()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.tableName = "adCampaignInternal"
    End Method
    

    Method jinit_AdvertisementCampaignInternalEntity:AdvertisementCampaignInternalEntity()
        Self.jinit_AbSqlBean(New UserDbInitInfo.jinit_UserDbInitInfo())
        Self.jfields_AdvertisementCampaignInternalEntity()
        Self.setTableName(Self.tableName)
        Return Self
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
    

    Method getCampaignsInStore:AdvertisementCampaignsInterface(storeName:String)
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
                vector.add(AdvertisementCampaignInterface(New AdvertisementCampaign.jinit_AdvertisementCampaign(hashMap_l)))
            End If
                index :+ 1
            Wend
        End If
        Return AdvertisementCampaignsInterface(New AdvertisementCampaigns.jinit_AdvertisementCampaigns(vector))
    End Method
    

    Method get:AdvertisementCampaignInterface(storeName:String, name:String)
        Local keysAndValues:HashMap = StdUtil_S.getInstance().createHashMap()
        keysAndValues.put(StoreFrontData_S.getInstance().NAME, storeName)
        keysAndValues.put(AdvertisementCampaignData_S.getInstance().NAME, name)
        Local hashMap_l:HashMap = Super.getRow(keysAndValues)
        If hashMap_l <> Null Then
            Return AdvertisementCampaignInterface(New AdvertisementCampaign.jinit_AdvertisementCampaign(hashMap_l))
        Else
            Return Null
        End If
        Return Null
    End Method
    

    Method update(updatedValues:HashMap)
        Super.updateWhere(EntryData_S.getInstance().getInstance().ID, String(updatedValues.get(EntryData_S.getInstance().getInstance().ID)), updatedValues)
    End Method
    

    Method createTableStatement:String()
        Local entryData_l:EntryData = EntryData_S.getInstance().getInstance()
        Local advertisementCampaignData_l:AdvertisementCampaignData = AdvertisementCampaignData_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.CREATE_TABLE)
        stringBuffer.append(Self.getTableName())
        stringBuffer.append(Self.sqlStrings_t.START)
        stringBuffer.append(entryData_l.ID).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(StoreFrontData_S.getInstance().NAME).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(advertisementCampaignData_l.NAME).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(advertisementCampaignData_l.DESCRIPTION).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(advertisementCampaignData_l.CONFIG).append(Self.sqlTypeStrings_t.BLOB_NOT_NULL).append(TimeData_S.getInstance().START).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(TimeData_S.getInstance().END_).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(entryData_l.TIMECREATED).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(entryData_l.LASTMODIFIED).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(Self.sqlStrings_t.PRIMARY_KEY).append(entryData_l.ID).append(Self.sqlStrings_t.END_)
        Return stringBuffer.toString()
    End Method
    

    Method createTable:String()
        Local returnStr:String = Super.createTable(Self.createTableStatement())
        Return returnStr
    End Method
    

    Method dropTable:String()
        Return Super.dropTable()
    End Method
    

    Method insert(values:BasicArrayList)
        Super.insert(values)
    End Method
End Type

Type AdvertisementCampaignInternalEntity_S
    Global jinst:AdvertisementCampaignInternalEntity_S

    Function jc:AdvertisementCampaignInternalEntity_S()
        If jinst = Null Then
            jinst = New AdvertisementCampaignInternalEntity_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

