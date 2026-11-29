' Generated Code Do Not Modify
' package org.allbinary.business.category.properties.root.store
' juses RootCategoryPropertiesInterface CategoryPropertiesInterface LogUtil AbPathData AbPath TransformInfoInterface CategoryData Exception StringValidationUtil CategoryUtil StringUtil Node HashMap TransformInfoHttpInterface StoreFrontFactory StoreFrontInterface HttpServletRequest URLGLOBALS CategoryHierarchyInterface JBoolean StdUtil BasicArrayListD BasicArrayList Document LogConfigTypes LogConfigTypeFactory StringMaker

Type RootStoreCategoryProperties Extends JObject Implements RootCategoryPropertiesInterface, CategoryPropertiesInterface
    Field logUtil_t:LogUtil
    Field pathData_RootStoreCategoryProperties:AbPathData
    Field fileAbPath_RootStoreCategoryProperties:AbPath
    Field abPath_RootStoreCategoryProperties_t:AbPath
    Field category_RootStoreCategoryProperties:String
    Field isRealRoot_RootStoreCategoryProperties_f:Int
    Field webAppAbPath:AbPath
    Field transformInfoInterface_t:TransformInfoInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RootStoreCategoryProperties()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.pathData_RootStoreCategoryProperties = AbPathData_S.getInstance()
    End Method
    

    Method jinit_RootStoreCategoryProperties:RootStoreCategoryProperties(transformInfoInterface_l:TransformInfoInterface)
        Self.jfields_RootStoreCategoryProperties()
        Self.transformInfoInterface_t = transformInfoInterface_l
        Self.abPath_RootStoreCategoryProperties_t = AbPath_S.createAbPath()
        Self.category_RootStoreCategoryProperties = CategoryData_S.getInstance().ROOTCATEGORY
        Self.isRealRoot_RootStoreCategoryProperties_f = True
        Self.initPath()
        Self.log()
        Return Self
    End Method
    

    Method jinit_RootStoreCategoryProperties:RootStoreCategoryProperties(transformInfoInterface_l:TransformInfoInterface, categoryAbPath:AbPath)
        Self.jfields_RootStoreCategoryProperties()
        Self.transformInfoInterface_t = transformInfoInterface_l
        Self.abPath_RootStoreCategoryProperties_t = categoryAbPath
        Self.category_RootStoreCategoryProperties = Self.pathData_RootStoreCategoryProperties.getNameFromPath(categoryAbPath.toString())
        If StringValidationUtil_S.getInstance().isEmpty(Self.category_RootStoreCategoryProperties) Then
            Self.isRealRoot_RootStoreCategoryProperties_f = True
            Self.category_RootStoreCategoryProperties = CategoryData_S.getInstance().ROOTCATEGORY
        End If
        Self.initPath()
        Self.log()
        Return Self
    End Method
    

    Method jinit_RootStoreCategoryProperties:RootStoreCategoryProperties(transformInfoInterface_l:TransformInfoInterface, node_l:Node)
        Self.jfields_RootStoreCategoryProperties()
        Self.transformInfoInterface_t = transformInfoInterface_l
        Local categoryPath:String = CategoryUtil_S.getNameFromNode(node_l)
        Self.abPath_RootStoreCategoryProperties_t = New AbPath.jinit_AbPath(categoryPath, StringUtil_S.getInstance().EMPTY_STRING)
        Self.category_RootStoreCategoryProperties = Self.pathData_RootStoreCategoryProperties.getNameFromPath(categoryPath)
        If StringValidationUtil_S.getInstance().isEmpty(Self.category_RootStoreCategoryProperties) Then
            Self.isRealRoot_RootStoreCategoryProperties_f = True
            Self.category_RootStoreCategoryProperties = CategoryData_S.getInstance().ROOTCATEGORY
        End If
        Self.initPath()
        Self.log()
        Return Self
    End Method
    

    Method jinit_RootStoreCategoryProperties:RootStoreCategoryProperties(transformInfoInterface_l:TransformInfoInterface, categoryPropertiesHashMap:HashMap)
        Self.jfields_RootStoreCategoryProperties()
        Self.transformInfoInterface_t = transformInfoInterface_l
        Local categoryPath:String = JR.newString(String(categoryPropertiesHashMap.get(CategoryData_S.getInstance().NAME)))
        Self.abPath_RootStoreCategoryProperties_t = New AbPath.jinit_AbPath(categoryPath, StringUtil_S.getInstance().EMPTY_STRING)
        Self.category_RootStoreCategoryProperties = Self.pathData_RootStoreCategoryProperties.getNameFromPath(categoryPath)
        If StringValidationUtil_S.getInstance().isEmpty(Self.category_RootStoreCategoryProperties) Then
            Self.isRealRoot_RootStoreCategoryProperties_f = True
            Self.category_RootStoreCategoryProperties = CategoryData_S.getInstance().ROOTCATEGORY
        End If
        Self.initPath()
        Self.log()
        Return Self
    End Method
    

    Method initPath()
        Local transformInfoHttpStoreInterface:TransformInfoHttpInterface = TransformInfoHttpInterface(Self.transformInfoInterface_t)
        Local storeFrontInterface_l:StoreFrontInterface = StoreFrontFactory_S.getInstance(transformInfoHttpStoreInterface.getStoreName())
        Local postPath:String = storeFrontInterface_l.getCurrentHostNamePath() + storeFrontInterface_l.getCategoryPath()
        Local httpServletRequest_l:HttpServletRequest = HttpServletRequest(transformInfoHttpStoreInterface.getPageContext().getRequest())
        Self.webAppAbPath = New AbPath.jinit_AbPath(JR.str(httpServletRequest_l.getContextPath()) + postPath, StringUtil_S.getInstance().EMPTY_STRING)
        Self.setRootFilePath(New AbPath.jinit_AbPath(URLGLOBALS_S.getMainPath() + postPath, StringUtil_S.getInstance().EMPTY_STRING))
    End Method
    

    Method isRealRoot:Int()
        Return Self.isRealRoot_RootStoreCategoryProperties_f
    End Method
    

    Method isRoot:Int()
        Return True
    End Method
    

    Method getKey:Object()
        Return Self.getValue()
    End Method
    

    Method setPath(path:AbPath)
        Self.abPath_RootStoreCategoryProperties_t = path
    End Method
    

    Method setRootFilePath(value:AbPath)
        Self.fileAbPath_RootStoreCategoryProperties = value
    End Method
    

    Method getRootFilePath:AbPath()
        Return Self.fileAbPath_RootStoreCategoryProperties
    End Method
    

    Method getValue:String()
        Return Self.category_RootStoreCategoryProperties
    End Method
    

    Method getWebAppPath:AbPath()
        Return Self.webAppAbPath
    End Method
    

    Method getPath:AbPath(categoryHierarchyInterface_l:CategoryHierarchyInterface)
        Return Self.abPath_RootStoreCategoryProperties_t
    End Method
    

    Method getFileName:String()
        Return ((Self.getValue() + AbPathData_S.getInstance().EXTENSION_SEP) + CategoryData_S.getInstance().UNCRYPTED_EXTENSION)
    End Method
    

    Method setValue(value:String)
        Self.category_RootStoreCategoryProperties = value
    End Method
    

    Method isValid:JBoolean()
        Return JBoolean_S.jc().TRUE_
    End Method
    

    Method toHashMap:HashMap()
        Local categoryHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
        categoryHashMap.put(CategoryData_S.getInstance().NAME, Self.getValue())
        Return categoryHashMap
    End Method
    

    Method toVector:BasicArrayList()
        Local categoryVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        categoryVector.add(Self.getValue())
        Return categoryVector
    End Method
    

    Method toValidationInfoDoc:Document()
        Return Null
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Return Null
    End Method
    

    Method validationInfo:String()
        Return ""
    End Method
    

    Method log()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().CATEGORY) Then
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("filePath = ").append(Self.fileAbPath_RootStoreCategoryProperties.toString()).append("~npath = ").append(Self.abPath_RootStoreCategoryProperties_t.toString()).append("~ncategory = ").append(Self.category_RootStoreCategoryProperties).toString(), Self, "log()")
        End If
    End Method
End Type

Type RootStoreCategoryProperties_S
    Global jinst:RootStoreCategoryProperties_S

    Function jc:RootStoreCategoryProperties_S()
        If jinst = Null Then
            jinst = New RootStoreCategoryProperties_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

