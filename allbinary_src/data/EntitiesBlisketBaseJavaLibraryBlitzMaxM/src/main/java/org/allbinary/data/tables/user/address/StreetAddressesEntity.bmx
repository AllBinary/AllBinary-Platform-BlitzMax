' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.address
' juses AbSqlBean StreetAddressesEntityInterface LogUtil UserDbInitInfo StdUtil HashMap UserData StreetAddressData LogConfigTypes LogConfigTypeFactory Exception JInteger TableDataFactory StreetAddress BasicArrayListD BasicArrayList StringUtil Calendar JLong StringMaker EntryData

Type StreetAddressesEntity Extends AbSqlBean Implements StreetAddressesEntityInterface
    ' logUtil is the field of AbSqlBean
    Field userName_StreetAddressesEntity:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StreetAddressesEntity()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_StreetAddressesEntity:StreetAddressesEntity()
        Self.jinit_AbSqlBean(New UserDbInitInfo.jinit_UserDbInitInfo())
        Self.jfields_StreetAddressesEntity()
        Return Self
    End Method
    

    Method jinit_StreetAddressesEntity:StreetAddressesEntity(userName:String)
        Self.jinit_AbSqlBean(New UserDbInitInfo.jinit_UserDbInitInfo())
        Self.jfields_StreetAddressesEntity()
        Self.userName_StreetAddressesEntity = userName
        Return Self
    End Method
    

    Method remove(index:JInteger)
        Try
            Local whereHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
            whereHashMap.put(UserData_S.jc().USERNAME, Self.userName_StreetAddressesEntity)
            whereHashMap.put(StreetAddressData_S.jc().ID, String(index.toString()))
            Super.deleteWhere(whereHashMap)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.commonStrings_t.SUCCESS, Self, "remove")
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "remove", e)
            End If
        End Try
    End Method
    

    Method add(address:StreetAddress)
        Self.add(address, TableDataFactory_S.getInstance().INTEGER_MAX_VALUE_STRING)
    End Method
    

    Method add(address:StreetAddress, index:String)
        Try
            Local values:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            values.add(index)
            values.add(Self.userName_StreetAddressesEntity)
            values.add(StringUtil_S.getInstance().EMPTY_STRING)
            values.add(address.getName())
            values.add(address.getStreet())
            values.add(address.getCity())
            values.add(address.getState())
            values.add(address.getCode())
            values.add(address.getCountry())
            Local calendar_l:Calendar = Calendar_S.getInstance()
            Local time:String = JR.newString(New JLong.jinit_JLong(calendar_l.getTimeInMillis()).toString())
            values.add(time)
            Super.insert(values)
            Self.setDefault(Self.getLastId())
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.commonStrings_t.SUCCESS, Self, "add")
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "add", e)
            End If
        End Try
    End Method
    

    Method update(address:StreetAddress)
        Try
            Local addressHashMap:HashMap = address.toHashMap()
            Local whereKeyValuePairs:HashMap = StdUtil_S.getInstance().createHashMap()
            whereKeyValuePairs.put(StreetAddressData_S.jc().ID, address.getId())
            whereKeyValuePairs.put(UserData_S.jc().USERNAME, Self.userName_StreetAddressesEntity)
            Super.updateWhere(whereKeyValuePairs, addressHashMap)
            Self.setDefault(address.getId())
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.commonStrings_t.SUCCESS, Self, "update")
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "add", e)
            End If
        End Try
    End Method
    

    Method getLastId:String()
        Return Super.getLargestIntegerInColumnWhere(StreetAddressData_S.jc().ID, UserData_S.jc().USERNAME, Self.userName_StreetAddressesEntity)
    End Method
    

    Method get:BasicArrayList()
        Try
            Local streetAddressVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            Local keyAndValue:HashMap = StdUtil_S.getInstance().createHashMap()
            keyAndValue.put(UserData_S.jc().USERNAME, Self.userName_StreetAddressesEntity)
            Local addressList:BasicArrayList = Super.getRows(keyAndValue)
            Local size:Int = addressList.size()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local addressHashMap:HashMap = HashMap(addressList.get(index))
                Local streetAddress_l:StreetAddress = New StreetAddress.jinit_StreetAddress(addressHashMap)
                If streetAddress_l <> Null Then
                    streetAddressVector.add(streetAddress_l)
                End If
                    index :+ 1
                Wend
            End If
            Return streetAddressVector
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, Self.commonStrings_t.GET, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method get:StreetAddress(index:JInteger)
        Try
            Local keyAndValue:HashMap = StdUtil_S.getInstance().createHashMap()
            keyAndValue.put(UserData_S.jc().USERNAME, Self.userName_StreetAddressesEntity)
            keyAndValue.put(StreetAddressData_S.jc().ID, index.toString())
            Local addressHashMap:HashMap = Super.getRow(keyAndValue)
            If addressHashMap <> Null Then
                Return New StreetAddress.jinit_StreetAddress(addressHashMap)
            Else
                Return Null
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, Self.commonStrings_t.GET, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method getDefault:StreetAddress()
        Try
            Local addressHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
            Local updateKeyAndValue:HashMap = StdUtil_S.getInstance().createHashMap()
            updateKeyAndValue.put(StreetAddressData_S.jc().DEFAULT_, StreetAddressData_S.jc().DEFAULT_)
            updateKeyAndValue.put(UserData_S.jc().USERNAME, Self.userName_StreetAddressesEntity)
            addressHashMap = Super.getRow(updateKeyAndValue)
            If addressHashMap <> Null Then
                Local streetAddress_l:StreetAddress = New StreetAddress.jinit_StreetAddress(addressHashMap)
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                    Self.logUtil_t.putF(Self.commonStrings_t.SUCCESS, Self, "getDefault")
                End If
                Return streetAddress_l
            Else
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                    Self.logUtil_t.putF("No Default Address Found", Self, "getDefault")
                End If
                Return Null
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "getDefault", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method setDefault(value:String)
        Try
            Local updateKeyAndValue:HashMap = StdUtil_S.getInstance().createHashMap()
            Local whereKeyAndValue:HashMap = StdUtil_S.getInstance().createHashMap()
            whereKeyAndValue.put(UserData_S.jc().USERNAME, Self.userName_StreetAddressesEntity)
            Local streetAddress_l:StreetAddress = Self.getDefault()
            If streetAddress_l <> Null Then
                updateKeyAndValue.put(StreetAddressData_S.jc().DEFAULT_, StringUtil_S.getInstance().EMPTY_STRING)
                whereKeyAndValue.put(StreetAddressData_S.jc().ID, streetAddress_l.getId())
                Super.updateWhere(whereKeyAndValue, updateKeyAndValue)
            End If
            whereKeyAndValue.put(StreetAddressData_S.jc().ID, value)
            updateKeyAndValue.put(StreetAddressData_S.jc().DEFAULT_, StreetAddressData_S.jc().DEFAULT_)
            Super.updateWhere(whereKeyAndValue, updateKeyAndValue)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.commonStrings_t.SUCCESS, Self, "setDefault")
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "setShippingAddress", e)
            End If
        End Try
    End Method
    

    Method getUserName:String()
        Return Self.userName_StreetAddressesEntity
    End Method
    

    Method createTableStatement:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.CREATE_TABLE).append(Self.getTableName()).append(Self.sqlStrings_t.START).append(StreetAddressData_S.jc().ID).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL).append(UserData_S.jc().USERNAME).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(StreetAddressData_S.jc().DEFAULT_).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(StreetAddressData_S.jc().NAME).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(StreetAddressData_S.jc().STREET).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN).append(StreetAddressData_S.jc().CITY).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN).append(StreetAddressData_S.jc().STATE).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN).append(StreetAddressData_S.jc().CODE).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN).append(StreetAddressData_S.jc().COUNTRY).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN).append(EntryData_S.getInstance().TIMECREATED).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(Self.sqlStrings_t.PRIMARY_KEY).append(StreetAddressData_S.jc().ID).append(Self.sqlStrings_t.END_)
        Return stringBuffer.toString()
    End Method
    

    Method createTable:String()
        Return Super.createTable(Self.createTableStatement())
    End Method
    

    Method drop:String()
        Return Super.dropTable()
    End Method
    

    Method dropTable:String()
        Return Super.dropTable()
    End Method
End Type

Type StreetAddressesEntity_S
    Global jinst:StreetAddressesEntity_S

    Function jc:StreetAddressesEntity_S()
        If jinst = Null Then
            jinst = New StreetAddressesEntity_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

