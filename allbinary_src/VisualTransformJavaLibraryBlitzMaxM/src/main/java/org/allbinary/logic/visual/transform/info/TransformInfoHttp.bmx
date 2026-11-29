' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info
' juses TransformInfo TransformInfoHttpInterface LogUtil AbContext LogConfigTypes LogConfigTypeFactory HashMap PageContext Exception RequestParams HttpServletRequest TransformInfoData StoreFrontData StringValidationUtil AbSqlData TransformInfoObjectConfig WeblisketSessionInterface AbPath URLGLOBALS FREEBLISKET_PATH_GLOBALS

Type TransformInfoHttp Extends TransformInfo Implements TransformInfoHttpInterface
    ' logUtil is the field of TransformInfo
    Field abContext_TransformInfoHttp_t:AbContext

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformInfoHttp()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TransformInfoHttp:TransformInfoHttp(propertiesHashMap:HashMap, pageContext_l:PageContext, crud:Int)
        Self.jinit_TransformInfo()
        Self.jfields_TransformInfoHttp()
        Self.abContext_TransformInfoHttp_t = New AbContext.jinit_AbContext(propertiesHashMap, pageContext_l)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Properties HashMap: " + propertiesHashMap.toString(), Self, "Constructor(HashMap, PageContext, boolean)")
        End If
        Self.override_(propertiesHashMap)
        Return Self
    End Method
    

    Method jinit_TransformInfoHttp:TransformInfoHttp(request:HttpServletRequest, propertiesHashMap:HashMap, pageContext_l:PageContext)
        Self.jinit_TransformInfo()
        Self.jfields_TransformInfoHttp()
        Self.abContext_TransformInfoHttp_t = New AbContext.jinit_AbContext(propertiesHashMap, pageContext_l)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Properties HashMap: " + propertiesHashMap.toString(), Self, "Constructor(HttpServletRequest, HashMap, PageContext)")
        End If
        Self.set(New RequestParams.jinit_RequestParams(HttpServletRequest(request)).toHashMap())
        Self.override_(propertiesHashMap)
        Return Self
    End Method
    

    Method jinit_TransformInfoHttp:TransformInfoHttp(databaseHashMap:HashMap, propertiesHashMap:HashMap, pageContext_l:PageContext)
        Self.jinit_TransformInfo()
        Self.jfields_TransformInfoHttp()
        Self.abContext_TransformInfoHttp_t = New AbContext.jinit_AbContext(propertiesHashMap, pageContext_l)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Properties HashMap: " + propertiesHashMap.toString(), Self, "Constructor(HashMap, HashMap, PageContext)")
        End If
        Self.set(databaseHashMap)
        Return Self
    End Method
    

    Method jinit_TransformInfoHttp:TransformInfoHttp(propertiesHashMap:HashMap, pageContext_l:PageContext)
        Self.jinit_TransformInfo()
        Self.jfields_TransformInfoHttp()
        Self.abContext_TransformInfoHttp_t = New AbContext.jinit_AbContext(propertiesHashMap, pageContext_l)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Properties HashMap: " + propertiesHashMap.toString(), Self, "Constructor(HashMap, PageContext)")
        End If
        Self.set(propertiesHashMap)
        Return Self
    End Method
    

    Method jinit_TransformInfoHttp:TransformInfoHttp(parentViewOfThisTransformInfoInterface:TransformInfoHttp)
        Self.jinit_TransformInfo()
        Self.jfields_TransformInfoHttp()
        Self.abContext_TransformInfoHttp_t = New AbContext.jinit_AbContext(parentViewOfThisTransformInfoInterface.getPropertiesHashMap(), parentViewOfThisTransformInfoInterface.getPageContext())
        Return Self
    End Method
    

    Method set(hashMap_l:HashMap)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Properties HashMap: " + hashMap_l.toString(), Self, "set()")
        End If
        Local transformInfoData_l:TransformInfoData = TransformInfoData_S.getInstance()
        Self.setName(String(hashMap_l.get(transformInfoData_l.NAME)))
        Self.setStoreName(String(hashMap_l.get(StoreFrontData_S.getInstance().NAME)))
        Self.setObjectFile(String(hashMap_l.get(transformInfoData_l.OBJECTFILENAME)))
        Self.setObject(String(hashMap_l.get(transformInfoData_l.OBJECT_)))
        Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
        Local objectConfigString:String = String(hashMap_l.get(transformInfoData_l.OBJECTCONFIG))
        If stringValidationUtil_l.isValidRequired(objectConfigString, 10, AbSqlData_S.jc().MAXBLOB) Then
            Self.setObjectConfig(objectConfigString)
        Else
            Self.setObjectConfig(New TransformInfoObjectConfig.jinit_TransformInfoObjectConfig(Self).toString())
        End If
        If (Not stringValidationUtil_l.isEmpty(String(hashMap_l.get(transformInfoData_l.OBJECTCONFIGFILENAME)))) Then
            Self.setObjectConfigFile(String(hashMap_l.get(transformInfoData_l.OBJECTCONFIGFILENAME)))
        End If
        Self.setTemplateFile(String(hashMap_l.get(transformInfoData_l.TEMPLATEFILENAME)))
        Self.setTemplate(String(hashMap_l.get(transformInfoData_l.TEMPLATE)))
        Self.setDataFile(String(hashMap_l.get(transformInfoData_l.DATAFILENAME)))
        Self.setData(String(hashMap_l.get(transformInfoData_l.DATA)))
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORY) Then
            Self.logUtil_t.putF(Self.log(), Self, "set()")
        End If
    End Method
    

    Method getWeblisketSession:WeblisketSessionInterface()
        Return Self.abContext_TransformInfoHttp_t.getWeblisketSession()
    End Method
    

    Method getPageContext:PageContext()
        Return Self.abContext_TransformInfoHttp_t.getPageContext()
    End Method
    

    Method getPropertiesHashMap:HashMap()
        Return Self.abContext_TransformInfoHttp_t.getPropertiesHashMap()
    End Method
    

    Method getTemplateFilePath:AbPath()
        Return New AbPath.jinit_AbPath(URLGLOBALS_S.getMainPath() + FREEBLISKET_PATH_GLOBALS_S.getInstance().XSLPATH, Self.getTemplateFile())
    End Method
    

    Method getObjectConfigFilePath:AbPath()
        Return New AbPath.jinit_AbPath(URLGLOBALS_S.getMainPath() + FREEBLISKET_PATH_GLOBALS_S.getInstance().XSLPATH, Self.getObjectConfigFile())
    End Method
    

    Method getDataFilePath:AbPath()
        Return New AbPath.jinit_AbPath(URLGLOBALS_S.getMainPath() + FREEBLISKET_PATH_GLOBALS_S.getInstance().XSLPATH, Self.getDataFile())
    End Method
End Type

Type TransformInfoHttp_S
    Global jinst:TransformInfoHttp_S

    Function jc:TransformInfoHttp_S()
        If jinst = Null Then
            jinst = New TransformInfoHttp_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

