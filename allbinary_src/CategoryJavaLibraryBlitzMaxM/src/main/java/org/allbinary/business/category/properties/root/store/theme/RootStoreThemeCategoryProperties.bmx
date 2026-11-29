' Generated Code Do Not Modify
' package org.allbinary.business.category.properties.root.store.theme
' juses RootStoreCategoryProperties TransformInfoInterface Exception AbPath Node HashMap TransformInfoHttpStoreInterface StoreFrontFactory StoreFrontInterface StringMaker AbPathData FREEBLISKET_PATH_GLOBALS StringUtil HttpServletRequest URLGLOBALS

Type RootStoreThemeCategoryProperties Extends RootStoreCategoryProperties
    

    Method jinit_RootStoreThemeCategoryProperties:RootStoreThemeCategoryProperties(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_RootStoreCategoryProperties(transformInfoInterface_l)
        Return Self
    End Method
    

    Method jinit_RootStoreThemeCategoryProperties:RootStoreThemeCategoryProperties(transformInfoInterface_l:TransformInfoInterface, abPath_l:AbPath)
        Self.jinit_RootStoreCategoryProperties(transformInfoInterface_l, abPath_l)
        Return Self
    End Method
    

    Method jinit_RootStoreThemeCategoryProperties:RootStoreThemeCategoryProperties(transformInfoInterface_l:TransformInfoInterface, node_l:Node)
        Self.jinit_RootStoreCategoryProperties(transformInfoInterface_l, node_l)
        Return Self
    End Method
    

    Method jinit_RootStoreThemeCategoryProperties:RootStoreThemeCategoryProperties(transformInfoInterface_l:TransformInfoInterface, categoryPropertiesHashMap:HashMap)
        Self.jinit_RootStoreCategoryProperties(transformInfoInterface_l, categoryPropertiesHashMap)
        Return Self
    End Method
    

    Method initPath()
        Local transformInfoHttpStoreInterface_l:TransformInfoHttpStoreInterface = TransformInfoHttpStoreInterface(Self.transformInfoInterface_t)
        Local storeFrontInterface_l:StoreFrontInterface = StoreFrontFactory_S.getInstance(transformInfoHttpStoreInterface_l.getStoreName())
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(AbPathData_S.getInstance().SEPARATOR)
        stringBuffer.append(FREEBLISKET_PATH_GLOBALS_S.getInstance().XSLPATH)
        stringBuffer.append(storeFrontInterface_l.getName())
        stringBuffer.append(AbPathData_S.getInstance().SEPARATOR)
        stringBuffer.append(FREEBLISKET_PATH_GLOBALS_S.getInstance().THEMEPATH)
        Local abPath_l:AbPath = New AbPath.jinit_AbPath(stringBuffer.toString(), StringUtil_S.getInstance().EMPTY_STRING)
        Local httpServletRequest_l:HttpServletRequest = HttpServletRequest(transformInfoHttpStoreInterface_l.getPageContext().getRequest())
        Self.webAppAbPath = New AbPath.jinit_AbPath(JR.str(httpServletRequest_l.getContextPath()) + abPath_l.toString(), StringUtil_S.getInstance().EMPTY_STRING)
        Self.setRootFilePath(New AbPath.jinit_AbPath(URLGLOBALS_S.getMainPath() + abPath_l.toString(), StringUtil_S.getInstance().EMPTY_STRING))
    End Method
End Type

Type RootStoreThemeCategoryProperties_S
    Global jinst:RootStoreThemeCategoryProperties_S

    Function jc:RootStoreThemeCategoryProperties_S()
        If jinst = Null Then
            jinst = New RootStoreThemeCategoryProperties_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

