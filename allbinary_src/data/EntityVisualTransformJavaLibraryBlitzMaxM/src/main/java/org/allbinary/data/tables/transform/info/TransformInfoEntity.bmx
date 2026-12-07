' Generated Code Do Not Modify
' package org.allbinary.data.tables.transform.info
' juses AbSqlBean TransformInfoEntityInterface LogUtil ServiceClientInformationInterfaceFactory AbeClientInformationInterface TransformInfoFactoryInterface TransformInfoObjectConfigAndManipulatorFactoryBase TransformInfoObjectConfigGeneratorFactoryInterface UserDbInitInfo LogConfigTypes LogConfigTypeFactory Exception BasicArrayList TransformInfoData StdUtil HashMap Encoder TransformInfoInterface PageContext BasicArrayListD StoreFrontData DomDocumentHelper StringMaker EntryData

Type TransformInfoEntity Extends AbSqlBean Implements TransformInfoEntityInterface
    ' logUtil is the field of AbSqlBean
    Field tableName:String
    Field abeClientInformation_TransformInfoEntity:AbeClientInformationInterface
    Field transformInfoFactoryInterface_TransformInfoEntity_t:TransformInfoFactoryInterface
    Field transformInfoObjectConfigAndManipulatorFactoryInterface_TransformInfoEntity:TransformInfoObjectConfigAndManipulatorFactoryBase
    Field transformInfoObjectConfigGeneratorFactoryInterface_TransformInfoEntity_t:TransformInfoObjectConfigGeneratorFactoryInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformInfoEntity()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.tableName = "transforminfo"
        Self.abeClientInformation_TransformInfoEntity = ServiceClientInformationInterfaceFactory_S.getInstance()
    End Method
    

    Method jinit_TransformInfoEntity:TransformInfoEntity(transformInfoObjectConfigGeneratorFactoryInterface_l:TransformInfoObjectConfigGeneratorFactoryInterface, transformInfoObjectConfigAndManipulatorFactoryInterface:TransformInfoObjectConfigAndManipulatorFactoryBase, transformInfoFactoryInterface_l:TransformInfoFactoryInterface)
        Self.jinit_AbSqlBean(New UserDbInitInfo.jinit_UserDbInitInfo())
        Self.jfields_TransformInfoEntity()
        Self.setTableName(Self.tableName)
        Self.transformInfoObjectConfigGeneratorFactoryInterface_TransformInfoEntity_t = transformInfoObjectConfigGeneratorFactoryInterface_l
        Self.transformInfoObjectConfigAndManipulatorFactoryInterface_TransformInfoEntity = transformInfoObjectConfigAndManipulatorFactoryInterface
        Self.transformInfoFactoryInterface_TransformInfoEntity_t = transformInfoFactoryInterface_l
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
            Super.deleteWhere(TransformInfoData_S.getInstance().NAME, value)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.commonStrings_t.SUCCESS, Self, Self.commonStrings_t.delete__u0)
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, Self.commonStrings_t.delete__u0, e)
            End If
        End Try
    End Method
    

    Method get:TransformInfoInterface(name:String, propertiesHashMap:HashMap, pageContext_l:PageContext)
        Local transformInfoData_l:TransformInfoData = TransformInfoData_S.getInstance()
        Local keysAndValues:HashMap = StdUtil_S.getInstance().createHashMap()
        keysAndValues.put(transformInfoData_l.NAME, name)
        Local hashMap_l:HashMap = Super.getRow(keysAndValues)
        If hashMap_l <> Null Then
            Local anyType:Object = hashMap_l.get(transformInfoData_l.OBJECTCONFIG)
            If anyType <> Null Then
                Local string__l:String = String(anyType)
                hashMap_l.put(transformInfoData_l.OBJECTCONFIG, JR.newString(Encoder_S.decode(string__l)))
            End If
            Local objectData:Object = hashMap_l.get(transformInfoData_l.DATA)
            If objectData <> Null Then
                Local string__l:String = String(objectData)
                hashMap_l.put(transformInfoData_l.DATA, JR.newString(Encoder_S.decode(string__l)))
            End If
            Return Self.transformInfoFactoryInterface_TransformInfoEntity_t.getInstance(hashMap_l, propertiesHashMap, pageContext_l)
        Else
            Return Null
        End If
        Return Null
    End Method
    

    Method getObjectConfigs:BasicArrayList(storeName:String)
        Local objectConfigVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local objectConfigColumnVector:BasicArrayList = Self.getColumnWhere(TransformInfoData_S.getInstance().OBJECTCONFIG, StoreFrontData_S.getInstance().NAME, storeName)
        Local size:Int = objectConfigColumnVector.size()
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < size
            Local objectConfigString:String = String(objectConfigColumnVector.get(i))
            objectConfigString = JR.newString(Encoder_S.decode(objectConfigString))
            objectConfigVector.add(Self.transformInfoObjectConfigAndManipulatorFactoryInterface_TransformInfoEntity.getInstance(Self.abeClientInformation_TransformInfoEntity, TransformInfoInterface(Self), DomDocumentHelper_S.create(objectConfigString)))
                i :+ 1
            Wend
        End If
        Return objectConfigVector
    End Method
    

    Method getNames:BasicArrayList(storeName:String)
        Local viewNameVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local columnVector:BasicArrayList = Self.getColumnWhere(TransformInfoData_S.getInstance().NAME, StoreFrontData_S.getInstance().NAME, storeName)
        Local size:Int = columnVector.size()
        If 1 Then
            Local i:Int = 0
            #jl2
            While i < size
            Local viewNameString:String = String(columnVector.get(i))
            viewNameVector.add(viewNameString)
                i :+ 1
            Wend
        End If
        Return viewNameVector
    End Method
    

    Method createTableStatement:String()
        Local transformInfoData_l:TransformInfoData = TransformInfoData_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.CREATE_TABLE)
        stringBuffer.append(Self.tableName)
        stringBuffer.append(Self.sqlStrings_t.START)
        stringBuffer.append(transformInfoData_l.NAME)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(StoreFrontData_S.getInstance().NAME)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(transformInfoData_l.OBJECTFILENAME)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(transformInfoData_l.OBJECT_)
        stringBuffer.append(Self.sqlTypeStrings_t.BLOB_NOT_NULL)
        stringBuffer.append(transformInfoData_l.OBJECTCONFIGFILENAME)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(transformInfoData_l.OBJECTCONFIG)
        stringBuffer.append(Self.sqlTypeStrings_t.BLOB_NOT_NULL)
        stringBuffer.append(transformInfoData_l.TEMPLATEFILENAME)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(transformInfoData_l.TEMPLATE)
        stringBuffer.append(Self.sqlTypeStrings_t.BLOB_NOT_NULL)
        stringBuffer.append(transformInfoData_l.DATAFILENAME)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(transformInfoData_l.DATA)
        stringBuffer.append(Self.sqlTypeStrings_t.BLOB_NOT_NULL)
        stringBuffer.append(EntryData_S.getInstance().LASTMODIFIED)
        stringBuffer.append(EntryData_S.getInstance().TIMECREATED)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(Self.sqlStrings_t.PRIMARY_KEY)
        stringBuffer.append(transformInfoData_l.NAME)
        stringBuffer.append(Self.sqlStrings_t.END_)
        Return stringBuffer.toString()
    End Method
    

    Method createTable:String()
        Return Super.createTable(Self.createTableStatement())
    End Method
    

    Method update(updatedValues:HashMap)
        Super.updateWhere(TransformInfoData_S.getInstance().NAME, String(updatedValues.get(TransformInfoData_S.getInstance().NAME)), updatedValues)
    End Method
    

    Method dropTable:String()
        Return Super.dropTable()
    End Method
End Type

Type TransformInfoEntity_S
    Global jinst:TransformInfoEntity_S

    Function jc:TransformInfoEntity_S()
        If jinst = Null Then
            jinst = New TransformInfoEntity_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

