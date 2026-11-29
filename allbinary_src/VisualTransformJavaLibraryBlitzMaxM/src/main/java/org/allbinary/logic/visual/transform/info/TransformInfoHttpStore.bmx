' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info
' juses TransformInfoHttp TransformInfoHttpStoreInterface LogUtil LogConfigTypes LogConfigTypeFactory HashMap PageContext Exception StringMaker StoreFrontData StoreFrontInterface URLGLOBALS FREEBLISKET_PATH_GLOBALS AbPathData AbPath

Type TransformInfoHttpStore Extends TransformInfoHttp Implements TransformInfoHttpStoreInterface
    ' logUtil is the field of TransformInfoHttp

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformInfoHttpStore()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TransformInfoHttpStore:TransformInfoHttpStore(propertiesHashMap:HashMap, pageContext_l:PageContext)
        Self.jinit_TransformInfoHttp(propertiesHashMap, pageContext_l, True)
        Self.jfields_TransformInfoHttpStore()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Properties HashMap: " + propertiesHashMap.toString(), Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method jinit_TransformInfoHttpStore:TransformInfoHttpStore(databaseHashMap:HashMap, propertiesHashMap:HashMap, pageContext_l:PageContext)
        Self.jinit_TransformInfoHttp(databaseHashMap, propertiesHashMap, pageContext_l)
        Self.jfields_TransformInfoHttpStore()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Database HashMap: ")
            stringBuffer.append(databaseHashMap.toString())
            stringBuffer.append("~nProperties HashMap: ")
            stringBuffer.append(propertiesHashMap.toString())
            Self.logUtil_t.putF(stringBuffer.toString(), Self, "Constructor(HashMap, HashMap , PageContext)")
        End If
        Self.setStoreName(String(databaseHashMap.get(StoreFrontData_S.getInstance().NAME)))
        Return Self
    End Method
    

    Method jinit_TransformInfoHttpStore:TransformInfoHttpStore(storeFrontInterface_l:StoreFrontInterface, propertiesHashMap:HashMap, pageContext_l:PageContext)
        Self.jinit_TransformInfoHttp(propertiesHashMap, pageContext_l)
        Self.jfields_TransformInfoHttpStore()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Properties HashMap: " + propertiesHashMap.toString(), Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Self.setStoreName(storeFrontInterface_l.getName())
        Return Self
    End Method
    

    Method getPath:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(URLGLOBALS_S.getMainPath())
        stringBuffer.append(FREEBLISKET_PATH_GLOBALS_S.getInstance().XSLPATH)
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
    

    Method setStoreName(value:String)
        Super.setStoreName(value)
    End Method
    

    Method getStoreName:String()
        Return Super.getStoreName()
    End Method
End Type

Type TransformInfoHttpStore_S
    Global jinst:TransformInfoHttpStore_S

    Function jc:TransformInfoHttpStore_S()
        If jinst = Null Then
            jinst = New TransformInfoHttpStore_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

