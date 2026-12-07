' Generated Code Do Not Modify
' package org.allbinary.data.tables.workflow
' juses AbSqlBean WorkFlowEntityInterface LogUtil ServiceClientInformationInterfaceFactory AbeClientInformationInterface UserDbInitInfo LogConfigTypes LogConfigTypeFactory Exception BasicArrayList StdUtil HashMap WorkFlowData StoreFrontData DbWorkFlowFactory WorkFlowInterface LicensingException BasicArrayListD StringMaker DynamicObjectData EntryData

Type WorkFlowEntity Extends AbSqlBean Implements WorkFlowEntityInterface
    ' logUtil is the field of AbSqlBean
    Field abeClientInformation_WorkFlowEntity:AbeClientInformationInterface
    Field tableName:String
    Field METHOD_GET_WorkFlowEntity:String
    Field METHOD_UPDATE_WorkFlowEntity:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WorkFlowEntity()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.abeClientInformation_WorkFlowEntity = ServiceClientInformationInterfaceFactory_S.getInstance()
        Self.tableName = "workflows"
        Self.METHOD_GET_WorkFlowEntity = "get()"
        Self.METHOD_UPDATE_WorkFlowEntity = "update"
    End Method
    

    Method jinit_WorkFlowEntity:WorkFlowEntity()
        Self.jinit_AbSqlBean(New UserDbInitInfo.jinit_UserDbInitInfo())
        Self.jfields_WorkFlowEntity()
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
    

    Method delete_(name:String, storeName:String)
        Try
            Local keysAndValues:HashMap = StdUtil_S.getInstance().createHashMap()
            keysAndValues.put(WorkFlowData_S.getInstance().NAME, name)
            keysAndValues.put(StoreFrontData_S.getInstance().NAME, storeName)
            Super.deleteWhere(keysAndValues)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.commonStrings_t.SUCCESS, Self, Self.commonStrings_t.delete__u0)
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, Self.commonStrings_t.delete__u0, e)
            End If
        End Try
    End Method
    

    Method get:WorkFlowInterface(name:String, storeName:String)
        Try
            Local keysAndValues:HashMap = StdUtil_S.getInstance().createHashMap()
            keysAndValues.put(WorkFlowData_S.getInstance().NAME, name)
            keysAndValues.put(StoreFrontData_S.getInstance().NAME, storeName)
            Local hashMap_l:HashMap = Super.getRow(keysAndValues)
            Return WorkFlowInterface(DbWorkFlowFactory_S.getInstance().getInstance(Self.abeClientInformation_WorkFlowEntity, hashMap_l))
        Catch e:LicensingException
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, Self.METHOD_GET_WorkFlowEntity, e)
            End If
            Throw e
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, Self.METHOD_GET_WorkFlowEntity, e)
            End If
            Throw e
        End Try
        Return Null
    End Method
    

    Method get:BasicArrayList(storeName:String)
        Try
            Local workFlowsVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            Local keysAndValues:HashMap = StdUtil_S.getInstance().createHashMap()
            keysAndValues.put(StoreFrontData_S.getInstance().NAME, storeName)
            Local hashMapVector:BasicArrayList = Super.getRows(keysAndValues)
            Local size:Int = hashMapVector.size()
            If 1 Then
                Local i:Int = 0
                #jl1
                While i < size
                Local workFlowHashMap:HashMap = HashMap(hashMapVector.get(i))
                If workFlowHashMap <> Null Then
                    workFlowsVector.add(DbWorkFlowFactory_S.getInstance().getInstance(Self.abeClientInformation_WorkFlowEntity, workFlowHashMap))
                End If
                    i :+ 1
                Wend
            End If
            Return workFlowsVector
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, Self.METHOD_GET_WorkFlowEntity, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method update(updatedValues:HashMap)
        Try
            Local wherekeysAndValues:HashMap = StdUtil_S.getInstance().createHashMap()
            wherekeysAndValues.put(WorkFlowData_S.getInstance().NAME, String(updatedValues.get(WorkFlowData_S.getInstance().NAME)))
            wherekeysAndValues.put(StoreFrontData_S.getInstance().NAME, String(updatedValues.get(StoreFrontData_S.getInstance().NAME)))
            Super.updateWhere(wherekeysAndValues, updatedValues)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, Self.METHOD_UPDATE_WorkFlowEntity, e)
            End If
        End Try
    End Method
    

    Method createTableStatement:String()
        Local workFlowData_l:WorkFlowData = WorkFlowData_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.CREATE_TABLE).append(Self.tableName).append(Self.sqlStrings_t.START).append(workFlowData_l.NAME).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(StoreFrontData_S.getInstance().NAME).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(DynamicObjectData_S.jc().NAME).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(workFlowData_l.DATA).append(Self.sqlTypeStrings_t.BLOB_NOT_NULL).append(EntryData_S.getInstance().TIMECREATED).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData_S.getInstance().LASTMODIFIED).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(Self.sqlStrings_t.PRIMARY_KEY).append(workFlowData_l.NAME).append(Self.sqlStrings_t.END_)
        Return stringBuffer.toString()
    End Method
    

    Method createTable:String()
        Return Super.createTable(Self.createTableStatement())
    End Method
    

    Method dropTable:String()
        Return Super.dropTable()
    End Method
End Type

Type WorkFlowEntity_S
    Global jinst:WorkFlowEntity_S

    Function jc:WorkFlowEntity_S()
        If jinst = Null Then
            jinst = New WorkFlowEntity_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

