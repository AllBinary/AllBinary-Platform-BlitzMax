' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info
' juses TransformInfoHttp LogUtil LogConfigTypes LogConfigTypeFactory StringMaker StringUtil HashMap PageContext Exception URLGLOBALS FREEBLISKET_PATH_GLOBALS AbPathData AbPath

Type TransformInfoHttpContext Extends TransformInfoHttp
    ' logUtil is the field of TransformInfoHttp

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformInfoHttpContext()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TransformInfoHttpContext:TransformInfoHttpContext(databaseHashMap:HashMap, propertiesHashMap:HashMap, pageContext_l:PageContext)
        Self.jinit_TransformInfoHttp(databaseHashMap, propertiesHashMap, pageContext_l)
        Self.jfields_TransformInfoHttpContext()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Database HashMap: ")
            stringBuffer.append(databaseHashMap.toString())
            stringBuffer.append("~nProperties HashMap: ")
            stringBuffer.append(propertiesHashMap.toString())
            Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Self.setStoreName(StringUtil_S.getInstance().EMPTY_STRING)
        Return Self
    End Method
    

    Method jinit_TransformInfoHttpContext:TransformInfoHttpContext(propertiesHashMap:HashMap, pageContext_l:PageContext)
        Self.jinit_TransformInfoHttp(propertiesHashMap, pageContext_l)
        Self.jfields_TransformInfoHttpContext()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Properties HashMap: " + propertiesHashMap.toString(), Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Self.setStoreName(StringUtil_S.getInstance().EMPTY_STRING)
        Return Self
    End Method
    

    Method getPath:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(URLGLOBALS_S.getMainPath())
        stringBuffer.append(FREEBLISKET_PATH_GLOBALS_S.getInstance().XSLPATH)
        stringBuffer.append(FREEBLISKET_PATH_GLOBALS_S.getInstance().INSTALLPATH)
        stringBuffer.append(Self.getStoreName())
        stringBuffer.append(AbPathData_S.getInstance().SEPARATOR)
        Return stringBuffer.toString()
    End Method
    

    Method getTemplateFilePath:AbPath()
        Return New AbPath.jinit_AbPath(Self.getPath(), Self.getTemplateFile())
    End Method
    

    Method getObjectConfigFilePath:AbPath()
        Return New AbPath.jinit_AbPath(Self.getPath(), Self.getObjectConfigFile())
    End Method
    

    Method getDataFilePath:AbPath()
        Return New AbPath.jinit_AbPath(Self.getPath(), Self.getDataFile())
    End Method
End Type

Type TransformInfoHttpContext_S
    Global jinst:TransformInfoHttpContext_S

    Function jc:TransformInfoHttpContext_S()
        If jinst = Null Then
            jinst = New TransformInfoHttpContext_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

