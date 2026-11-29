' Generated Code Do Not Modify
' package org.allbinary.business.category.properties.root
' juses RootCategoryPropertiesInterface CategoryData AbPathData Exception RuntimeException AbPath CategoryHierarchyInterface JBoolean StdUtil HashMap BasicArrayListD BasicArrayList Document Node

Type RootCategoryPropertiesAbstract Extends JObject Implements RootCategoryPropertiesInterface
    Field category_RootCategoryPropertiesAbstract:String
    Field fileName_RootCategoryPropertiesAbstract:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RootCategoryPropertiesAbstract()
        Self.category_RootCategoryPropertiesAbstract = CategoryData_S.getInstance().ROOTCATEGORY
        Self.fileName_RootCategoryPropertiesAbstract = (Self.category_RootCategoryPropertiesAbstract + AbPathData_S.getInstance().EXTENSION_SEP) + CategoryData_S.getInstance().UNCRYPTED_EXTENSION
    End Method
    

    Method jinit_RootCategoryPropertiesAbstract:RootCategoryPropertiesAbstract()
        Self.jfields_RootCategoryPropertiesAbstract()
        Return Self
    End Method
    

    Method getKey:Object()
        Return Self.getValue()
    End Method
    

    Method getValue:String()
        Return Self.category_RootCategoryPropertiesAbstract
    End Method
    

    Method setValue(value:String)
        Throw New Exception.jinit_Exception("No Value Allowed")
    End Method
    

    Method setRootFilePath(value:AbPath)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method setRootFilePath(value:String)
        Throw New Exception.jinit_Exception("No Value Allowed")
    End Method
    

    Method getRootFilePath:AbPath()
        Throw New Exception.jinit_Exception("No Value Allowed")
    End Method
    

    Method isRealRoot:Int()
        Throw New Exception.jinit_Exception("No A Real Root")
    End Method
    

    Method isRoot:Int()
        Throw New Exception.jinit_Exception("Root but not implemented")
    End Method
    

    Method getWebAppPath:String(categoryHierarchyInterface_l:CategoryHierarchyInterface)
        Throw New Exception.jinit_Exception("Not Root")
    End Method
    

    Method getPath:AbPath(categoryHierarchyInterface_l:CategoryHierarchyInterface)
        Return AbPath_S.createAbPath()
    End Method
    

    Method getFileName:String()
        Return Self.fileName_RootCategoryPropertiesAbstract
    End Method
    

    Method isValid:JBoolean()
        Return JBoolean_S.jc().TRUE_
    End Method
    

    Method toHashMap:HashMap()
        Local categoryHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
        categoryHashMap.put(CategoryData_S.getInstance().NAME, Self.category_RootCategoryPropertiesAbstract)
        Return categoryHashMap
    End Method
    

    Method toVector:BasicArrayList()
        Local categoryVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        categoryVector.add(Self.category_RootCategoryPropertiesAbstract)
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
End Type

Type RootCategoryPropertiesAbstract_S
    Global jinst:RootCategoryPropertiesAbstract_S

    Function jc:RootCategoryPropertiesAbstract_S()
        If jinst = Null Then
            jinst = New RootCategoryPropertiesAbstract_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

