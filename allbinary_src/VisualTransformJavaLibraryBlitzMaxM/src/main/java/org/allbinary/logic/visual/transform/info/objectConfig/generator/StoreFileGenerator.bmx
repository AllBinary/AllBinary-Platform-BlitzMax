' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info.objectConfig.generator
' juses TransformInfoObjectConfigGenerator LogUtil CommonStrings AbPath AbFile TransformInfoHttpInterface WeblisketSession StringMaker URLGLOBALS AbPathData StringUtil InputOutputTypeData StringValidationUtil TransformInfoHttpStoreInterface StdUtil HashMap TransformInfosData CommonSeps Replace Exception LogConfigTypes LogConfigTypeFactory TransformInfoInterface ByteArrayInputStream InputStream FileUtil

Type StoreFileGenerator Extends TransformInfoObjectConfigGenerator
    Field logUtil_t:LogUtil
    ' commonStrings is the field of TransformInfoObjectConfigGenerator
    Field output_StoreFileGenerator:String
    Field fileAbPath_StoreFileGenerator:AbPath
    Field file_StoreFileGenerator:AbFile

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreFileGenerator()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_StoreFileGenerator:StoreFileGenerator(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_TransformInfoObjectConfigGenerator()
        Self.jfields_StoreFileGenerator()
        Local httpTransformInfoInterface:TransformInfoHttpInterface = TransformInfoHttpInterface(transformInfoInterface_l)
        Local weblisketSession_l:WeblisketSession = New WeblisketSession.jinit_WeblisketSession(httpTransformInfoInterface.getPropertiesHashMap(), httpTransformInfoInterface.getPageContext())
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(URLGLOBALS_S.getWebappPath())
        stringBuffer.append(weblisketSession_l.getStoreName())
        stringBuffer.append(AbPathData_S.getInstance().SEPARATOR)
        Local abPath_l:AbPath = New AbPath.jinit_AbPath(stringBuffer.toString(), StringUtil_S.getInstance().EMPTY_STRING)
        Local fileName:String = String(httpTransformInfoInterface.getPropertiesHashMap().get(InputOutputTypeData_S.getInstance().FILE))
        Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
        If stringValidationUtil_l.isEmpty(fileName) Then
            Local transformInfoHttpStoreInterface_l:TransformInfoHttpStoreInterface = TransformInfoHttpStoreInterface(transformInfoInterface_l)
            fileName = (transformInfoInterface_l.getName())[(transformInfoHttpStoreInterface_l.getStoreName()).Length + 1..]
            Local outputMappingHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
            outputMappingHashMap.put(TransformInfosData_S.getInstance().PREVIEW, "Preview")
            outputMappingHashMap.put(TransformInfosData_S.getInstance().SMALL_PREVIEW, "SmallPreview")
            outputMappingHashMap.put(CommonSeps_S.getInstance().SPACE, StringUtil_S.getInstance().EMPTY_STRING)
            Local replace_l:Replace = New Replace.jinit_Replace(outputMappingHashMap)
            fileName = replace_l.all(fileName)
        End If
        If stringValidationUtil_l.isEmpty(fileName) Then
            Throw New Exception.jinit_Exception("TransformInfoObjectConfigGenerator FileName Not Specified")
        End If
        Local tempOutput:String = String(httpTransformInfoInterface.getPropertiesHashMap().get(InputOutputTypeData_S.getInstance().NAME))
        If stringValidationUtil_l.isEmpty(tempOutput) Then
            tempOutput = InputOutputTypeData_S.getInstance().DEFAULT_
        End If
        Self.output_StoreFileGenerator = tempOutput
        If stringValidationUtil_l.isEmpty(Self.output_StoreFileGenerator) Then
            Throw New Exception.jinit_Exception("TransformInfoObjectConfigGenerator Output=extension Not Specified")
        End If
        stringBuffer = New StringMaker.jinit_StringMaker()
        stringBuffer.append(fileName)
        stringBuffer.append(AbPathData_S.getInstance().EXTENSION_SEP)
        stringBuffer.append(Self.output_StoreFileGenerator)
        abPath_l = New AbPath.jinit_AbPath(abPath_l.toString(), stringBuffer.toString())
        Self.fileAbPath_StoreFileGenerator = abPath_l
        Self.file_StoreFileGenerator = AbFile_S.createAbFileFromAbPath(Self.fileAbPath_StoreFileGenerator)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("File: " + Self.fileAbPath_StoreFileGenerator.toString(), Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method process:String(input:String)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Processing", Self, Self.commonStrings_t.PROCESS)
        End If
        If (Not Self.file_StoreFileGenerator.exists()) Then
            Self.file_StoreFileGenerator.createNewFile()
        End If
        If Self.file_StoreFileGenerator.exists() Then
            Local inputStream_l:InputStream = New ByteArrayInputStream.jinit_ByteArrayInputStream(JR.string_getBytes(input))
            FileUtil_S.getInstance().write(inputStream_l, Self.file_StoreFileGenerator)
        Else
            Throw New Exception.jinit_Exception("Could Not Create: " + Self.fileAbPath_StoreFileGenerator.toString())
        End If
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Processed", Self, Self.commonStrings_t.PROCESS)
        End If
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Method
End Type

Type StoreFileGenerator_S
    Global jinst:StoreFileGenerator_S

    Function jc:StoreFileGenerator_S()
        If jinst = Null Then
            jinst = New StoreFileGenerator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

