' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info
' juses TransformInfoInterface LogUtil CommonStrings ServiceClientInformationInterfaceFactory AbeClientInformationInterface TransformInfoObjectConfigInterface StringUtil Exception TransformInfoData StringValidationUtil LogConfigTypes LogConfigTypeFactory StringMaker StoreFrontData URLGLOBALS FREEBLISKET_PATH_GLOBALS AbPathData AbPath CryptFileReader TransformInfoObjectData OutputTypeData TransformInfoObjectConfig TransformInfoTemplateData TransformInfoDataData HashMap CommonSeps TransformInfoObjectConfigAndManipulatorFactory DomDocumentHelper Document AbFilePath XmlDocumentHelper StdUtil Encoder Calendar JLong EntryData BasicArrayListD BasicArrayList

Type TransformInfo Extends JObject Implements TransformInfoInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field abeClientInformation_TransformInfo:AbeClientInformationInterface
    Field isChild_TransformInfo_f:Int
    Field name_TransformInfo:String
    Field storeName_TransformInfo:String
    Field objectFileName_TransformInfo:String
    Field anyType_TransformInfo:Object
    Field objectConfigFileName_TransformInfo:String
    Field objectConfigInterface_TransformInfo:TransformInfoObjectConfigInterface
    Field template_TransformInfo:String
    Field templateFileName_TransformInfo:String
    Field dataFileName_TransformInfo:String
    Field data_TransformInfo:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformInfo()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.abeClientInformation_TransformInfo = ServiceClientInformationInterfaceFactory_S.getInstance()
        Self.isChild_TransformInfo_f = False
        Self.data_TransformInfo = StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method jinit_TransformInfo:TransformInfo()
        Self.jfields_TransformInfo()
        Return Self
    End Method
    

    Method jinit_TransformInfo:TransformInfo(name:String)
        Self.jfields_TransformInfo()
        Self.setName(name)
        Return Self
    End Method
    

    Method jinit_TransformInfo:TransformInfo(name:String, objectFileName:String, objectConfigFileName:String, templateFileName:String, dataFileName:String)
        Self.jfields_TransformInfo()
        Self.setName(name)
        Self.setObjectFile(objectFileName)
        Self.setObjectConfigFile(objectConfigFileName)
        Self.setTemplateFile(templateFileName)
        Self.setDataFile(dataFileName)
        Return Self
    End Method
    

    Method override_(hashMap_l:HashMap)
        Local transformInfoData_l:TransformInfoData = TransformInfoData_S.getInstance()
        Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
        Local aName:String = String(hashMap_l.get(transformInfoData_l.NAME))
        If (Not stringValidationUtil_l.isEmpty(aName)) Then
            Self.name_TransformInfo = aName
        End If
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("TransformInfo properties overridden for: ")
            stringBuffer.append(Self.getName())
            stringBuffer.append("~n properties: ")
            stringBuffer.append(hashMap_l.toString())
            Self.logUtil_t.putF(stringBuffer.toString(), Self, "override(HashMap hashMap)")
        End If
        Local aStoreName:String = String(hashMap_l.get(StoreFrontData_S.getInstance().NAME))
        If (Not stringValidationUtil_l.isEmpty(aStoreName)) Then
            Self.storeName_TransformInfo = aStoreName
        End If
        Local aObjectFileName:String = String(hashMap_l.get(transformInfoData_l.OBJECTFILENAME))
        If (Not stringValidationUtil_l.isEmpty(aObjectFileName)) Then
            Self.objectFileName_TransformInfo = aObjectFileName
        End If
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(URLGLOBALS_S.getMainPath())
        stringBuffer.append(FREEBLISKET_PATH_GLOBALS_S.getInstance().XSLPATH)
        stringBuffer.append(Self.storeName_TransformInfo)
        stringBuffer.append(AbPathData_S.getInstance().SEPARATOR)
        Local fileAbPath:AbPath = New AbPath.jinit_AbPath(stringBuffer.toString(), StringUtil_S.getInstance().EMPTY_STRING)
        Local aObject:String = String(hashMap_l.get(transformInfoData_l.OBJECT_))
        If (Not stringValidationUtil_l.isEmpty(aObject)) Then
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("TransformInfo override view Object for: " + Self.getName(), Self, "override(HashMap hashMap)")
            End If
            Local fileDataString:String = New CryptFileReader.jinit_CryptFileReader(TransformInfoObjectData_S.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectData_S.getInstance().ENCRYPTED_EXTENSION).get(New AbPath.jinit_AbPath(fileAbPath.toString(), aObject))
            If fileDataString <> Null Then
                Self.anyType_TransformInfo = fileDataString
            End If
        End If
        If (Not stringValidationUtil_l.isEmpty(String(hashMap_l.get(transformInfoData_l.OBJECTCONFIG)))) Then
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("TransformInfo override ObjectConfig for: " + Self.getName(), Self, "override(HashMap hashMap)")
            End If
            Self.setObjectConfig(String(hashMap_l.get(transformInfoData_l.OBJECTCONFIG)))
        End If
        Local objectConfigFileName:String = String(hashMap_l.get(transformInfoData_l.OBJECTCONFIGFILENAME))
        If (Not stringValidationUtil_l.isEmpty(objectConfigFileName)) Then
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("TransformInfo override ObjectConfig File for: " + Self.getName(), Self, "override(HashMap hashMap)")
            End If
            Self.setObjectConfigFile(objectConfigFileName)
        End If
        Local type_:String = String(hashMap_l.get(OutputTypeData_S.getInstance().NAME))
        If (Not stringValidationUtil_l.isEmpty(type_)) Then
            If Self.getObjectConfigInterface() = Null Then
                Self.setObjectConfigInterface(New TransformInfoObjectConfig.jinit_TransformInfoObjectConfig(Self))
            End If
            Self.getObjectConfigInterface().setOutputTypeName(type_)
        End If
        Local aTemplateFileName:String = String(hashMap_l.get(transformInfoData_l.TEMPLATEFILENAME))
        If (Not stringValidationUtil_l.isEmpty(aTemplateFileName)) Then
            Self.templateFileName_TransformInfo = aTemplateFileName
        End If
        Local aTemplate:String = String(hashMap_l.get(transformInfoData_l.TEMPLATE))
        If (Not stringValidationUtil_l.isEmpty(aTemplate)) Then
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("TransformInfo override Template for: " + Self.getName(), Self, "override(HashMap hashMap)")
            End If
            Local fileDataString:String = New CryptFileReader.jinit_CryptFileReader(TransformInfoTemplateData_S.getInstance().UNCRYPTED_EXTENSION, TransformInfoTemplateData_S.getInstance().ENCRYPTED_EXTENSION).get(New AbPath.jinit_AbPath(fileAbPath.toString(), aTemplate))
            If (Not stringValidationUtil_l.isEmpty(fileDataString)) Then
                Self.template_TransformInfo = fileDataString
            End If
        End If
        Local aDataFileName:String = String(hashMap_l.get(transformInfoData_l.DATAFILENAME))
        If (Not stringValidationUtil_l.isEmpty(aDataFileName)) Then
            Self.dataFileName_TransformInfo = aDataFileName
        End If
        Local aData:String = String(hashMap_l.get(transformInfoData_l.DATA))
        If (Not stringValidationUtil_l.isEmpty(aData)) Then
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("TransformInfo override Data for: " + Self.getName(), Self, "override(HashMap hashMap)")
            End If
            Local fileDataString:String = New CryptFileReader.jinit_CryptFileReader(TransformInfoDataData_S.getInstance().UNCRYPTED_EXTENSION, TransformInfoDataData_S.getInstance().ENCRYPTED_EXTENSION).get(New AbPath.jinit_AbPath(fileAbPath.toString(), aData))
            If (Not stringValidationUtil_l.isEmpty(fileDataString)) Then
                Self.data_TransformInfo = fileDataString
            End If
        End If
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            stringBuffer = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Name: ")
            stringBuffer.append(aName)
            stringBuffer.append("~nTemp Object File: ")
            stringBuffer.append(aObject)
            stringBuffer.append("~nTemp Object Config File: ")
            stringBuffer.append(Self.getObjectConfigFilePath().toString())
            stringBuffer.append("~nTemp Template File: ")
            stringBuffer.append(aTemplate)
            stringBuffer.append("~nTemp Data File: ")
            stringBuffer.append(aData)
            stringBuffer.append("~nStore Name: ")
            stringBuffer.append(aStoreName)
            stringBuffer.append("~nObjectFile: ")
            stringBuffer.append(Self.getObjectFile())
            stringBuffer.append("->TransformInfo")
            Self.logUtil_t.putF(stringBuffer.toString(), Self, "TransformInfoInterface(HashMap)")
        End If
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORY) Then
            Self.logUtil_t.putF(Self.log(), Self, "override")
        End If
    End Method
    

    Method log:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("Name: ")
        stringBuffer.append(Self.name_TransformInfo)
        stringBuffer.append("~nObject File: ")
        stringBuffer.append(Self.objectFileName_TransformInfo)
        stringBuffer.append("~nObject Config File Path: ")
        stringBuffer.append(Self.getObjectConfigFile())
        stringBuffer.append("~nTemplate File: ")
        stringBuffer.append(Self.templateFileName_TransformInfo)
        stringBuffer.append("~nData File: ")
        stringBuffer.append(Self.dataFileName_TransformInfo)
        stringBuffer.append("~nStore Name: ")
        stringBuffer.append(Self.storeName_TransformInfo)
        stringBuffer.append(CommonSeps_S.getInstance().NEW_LINE)
        stringBuffer.append(Self.getObjectFile())
        stringBuffer.append("->TransformInfo")
        stringBuffer.append("TransformInfoInterface(HashMap)")
        Return stringBuffer.toString()
    End Method
    

    Method setName(value:String)
        Self.name_TransformInfo = value
    End Method
    

    Method setStoreName(value:String)
        Self.storeName_TransformInfo = value
    End Method
    

    Method getStoreName:String()
        Return Self.storeName_TransformInfo
    End Method
    

    Method setObject(anyType:Object)
        Self.anyType_TransformInfo = anyType
    End Method
    

    Method setObjectFile(value:String)
        Self.objectFileName_TransformInfo = value
    End Method
    

    Method setTemplate(value:String)
        Self.template_TransformInfo = value
    End Method
    

    Method setTemplateFile(value:String)
        Self.templateFileName_TransformInfo = value
    End Method
    

    Method setObjectConfigFileName(value:String)
        Self.objectConfigFileName_TransformInfo = value
    End Method
    

    Method setObjectConfigFile(value:String)
        Self.objectConfigFileName_TransformInfo = value
        Self.setObjectConfigInterface(TransformInfoObjectConfigAndManipulatorFactory_S.getInstance().getInstance(Self.abeClientInformation_TransformInfo, Self, Self.getObjectConfigFilePath()))
    End Method
    

    Method setObjectConfig(value:String)
        Local document_l:Document = DomDocumentHelper_S.create(value)
        Self.setObjectConfigInterface(TransformInfoObjectConfigAndManipulatorFactory_S.getInstance().getInstance(Self.abeClientInformation_TransformInfo, Self, document_l))
    End Method
    

    Method setDataFile(value:String)
        Self.dataFileName_TransformInfo = value
    End Method
    

    Method setData(value:String)
        Self.data_TransformInfo = value
    End Method
    

    Method getName:String()
        Return Self.name_TransformInfo
    End Method
    

    Method getObject:Object()
        Return Self.anyType_TransformInfo
    End Method
    

    Method getObjectFile:String()
        Return Self.objectFileName_TransformInfo
    End Method
    

    Method getTemplate:String()
        Return Self.template_TransformInfo
    End Method
    

    Method getTemplateFile:String()
        Return Self.templateFileName_TransformInfo
    End Method
    

    Method getTemplateFilePath:AbPath()
        Return New AbFilePath.jinit_AbFilePath(Self.getTemplateFile())
    End Method
    

    Method getObjectConfigFilePath:AbPath()
        Return New AbFilePath.jinit_AbFilePath(Self.getObjectConfigFile())
    End Method
    

    Method getDataFilePath:AbPath()
        Return New AbFilePath.jinit_AbFilePath(Self.getDataFile())
    End Method
    

    Method getObjectConfigFile:String()
        Return Self.objectConfigFileName_TransformInfo
    End Method
    

    Method getData:String()
        Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
        Local dataFileString:String = Self.getDataFile()
        If (Not stringValidationUtil_l.isEmpty(dataFileString)) Then
            Try
                Local fileData:String = New CryptFileReader.jinit_CryptFileReader(TransformInfoDataData_S.getInstance().UNCRYPTED_EXTENSION, TransformInfoDataData_S.getInstance().ENCRYPTED_EXTENSION).get(Self.getDataFilePath())
                If (Not stringValidationUtil_l.isEmpty(Self.data_TransformInfo)) Then
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                        Self.logUtil_t.putF("Data File overriding existing data: " + JR.str(Self.getDataFilePath()), Self, "getData()")
                    End If
                End If
                Self.data_TransformInfo = fileData
            Catch e:Exception
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                    Self.logUtil_t.put("Could Not Load Data from: " + Self.getDataFile(), Self, "getData()", e)
                End If
            End Try
        End If
        Try
            If (Not stringValidationUtil_l.isEmpty(Self.data_TransformInfo)) Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                    Self.logUtil_t.putF("Data: " + XmlDocumentHelper_S.toString(DomDocumentHelper_S.create(Self.data_TransformInfo)), Self, "getData()")
                End If
            Else
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                    Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                    stringBuffer.append("Name: ")
                    stringBuffer.append(Self.name_TransformInfo)
                    stringBuffer.append("~nEmpty Data For: ")
                    stringBuffer.append(dataFileString)
                    stringBuffer.append("~nPath: ")
                    stringBuffer.append(Self.getDataFilePath().toFileSystemString())
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                        Self.logUtil_t.putF(stringBuffer.toString(), Self, "getData()")
                    End If
                End If
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Could Not Preview Data: " + Self.data_TransformInfo, Self, "getData()", e)
            End If
        End Try
        Return Self.data_TransformInfo
    End Method
    

    Method getDataDocument:Document()
        Local localData:String = Self.getData()
        Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
        If stringValidationUtil_l.isEmpty(localData) Then
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.putF("No Data So Creating New Document", Self, "getDataDocument()")
            End If
            Return DomDocumentHelper_S.create()
        Else
            Local document_l:Document = DomDocumentHelper_S.create(localData)
            Return document_l
        End If
        Return Null
    End Method
    

    Method getDataFile:String()
        Return Self.dataFileName_TransformInfo
    End Method
    

    Method toHashMap:HashMap()
        Local transformInfoData_l:TransformInfoData = TransformInfoData_S.getInstance()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(transformInfoData_l.NAME, Self.name_TransformInfo)
        hashMap_l.put(StoreFrontData_S.getInstance().NAME, Self.storeName_TransformInfo)
        hashMap_l.put(transformInfoData_l.OBJECTFILENAME, Self.objectFileName_TransformInfo)
        hashMap_l.put(transformInfoData_l.OBJECT_, Self.anyType_TransformInfo)
        hashMap_l.put(transformInfoData_l.OBJECTCONFIGFILENAME, Self.getObjectConfigFile())
        hashMap_l.put(transformInfoData_l.OBJECTCONFIG, Encoder_S.encode(JR.string_getBytes(Self.getObjectConfigInterface().toString())))
        hashMap_l.put(transformInfoData_l.TEMPLATEFILENAME, Self.templateFileName_TransformInfo)
        hashMap_l.put(transformInfoData_l.TEMPLATE, Self.template_TransformInfo)
        hashMap_l.put(transformInfoData_l.DATAFILENAME, Self.dataFileName_TransformInfo)
        hashMap_l.put(transformInfoData_l.DATA, Encoder_S.encode(JR.string_getBytes(Self.data_TransformInfo)))
        Local calendar_l:Calendar = Calendar_S.getInstance()
        Local time:String = JR.newString(New JLong.jinit_JLong(calendar_l.getTimeInMillis()).toString())
        hashMap_l.put(EntryData_S.getInstance().LASTMODIFIED, time)
        Return hashMap_l
    End Method
    

    Method toVector:BasicArrayList()
        Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        vector.add(Self.name_TransformInfo)
        vector.add(Self.storeName_TransformInfo)
        vector.add(Self.objectFileName_TransformInfo)
        vector.add(Self.anyType_TransformInfo)
        vector.add(Self.getObjectConfigFile())
        vector.add(Encoder_S.encode(JR.string_getBytes(Self.getObjectConfigInterface().toString())))
        vector.add(Self.templateFileName_TransformInfo)
        vector.add(Self.template_TransformInfo)
        vector.add(Self.dataFileName_TransformInfo)
        vector.add(Encoder_S.encode(JR.string_getBytes(Self.data_TransformInfo)))
        Local calendar_l:Calendar = Calendar_S.getInstance()
        Local time:String = JR.newString(New JLong.jinit_JLong(calendar_l.getTimeInMillis()).toString())
        vector.add(time)
        vector.add(time)
        Return vector
    End Method
    

    Method getKey:Object()
        Return Self.getName()
    End Method
    

    Method setChild()
        Self.isChild_TransformInfo_f = True
    End Method
    

    Method isChild:Int()
        Return Self.isChild_TransformInfo_f
    End Method
    

    Method getObjectConfigInterface:TransformInfoObjectConfigInterface()
        Return Self.objectConfigInterface_TransformInfo
    End Method
    

    Method setObjectConfigInterface(objectConfigInterface:TransformInfoObjectConfigInterface)
        Self.objectConfigInterface_TransformInfo = objectConfigInterface
    End Method
End Type

Type TransformInfo_S
    Global jinst:TransformInfo_S

    Function jc:TransformInfo_S()
        If jinst = Null Then
            jinst = New TransformInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

