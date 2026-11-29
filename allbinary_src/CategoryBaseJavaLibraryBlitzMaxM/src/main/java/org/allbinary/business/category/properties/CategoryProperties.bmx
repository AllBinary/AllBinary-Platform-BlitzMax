' Generated Code Do Not Modify
' package org.allbinary.business.category.properties
' juses CategoryPropertiesInterface LogUtil CategoryUtil Node CategoryData HashMap AbPathData StringMaker BasicArrayListD BasicArrayList CategoryInterface Exception LogConfigTypes LogConfigTypeFactory AbPath StringUtil CategoryHierarchyInterface JBoolean StringValidationUtil AbSqlData StdUtil Document

Type CategoryProperties Extends JObject Implements CategoryPropertiesInterface
    Field logUtil_t:LogUtil
    Field category_CategoryProperties:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CategoryProperties()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_CategoryProperties:CategoryProperties(name:String)
        Self.jfields_CategoryProperties()
        Self.category_CategoryProperties = name
        Return Self
    End Method
    

    Method jinit_CategoryProperties:CategoryProperties(node_l:Node)
        Self.jfields_CategoryProperties()
        Self.category_CategoryProperties = CategoryUtil_S.getNameFromNode(node_l)
        Return Self
    End Method
    

    Method jinit_CategoryProperties:CategoryProperties(categoryPropertiesHashMap:HashMap)
        Self.jfields_CategoryProperties()
        Self.category_CategoryProperties = JR.newString(String(categoryPropertiesHashMap.get(CategoryData_S.getInstance().NAME)))
        Return Self
    End Method
    

    Method isRealRoot:Int()
        Return False
    End Method
    

    Method isRoot:Int()
        Return False
    End Method
    

    Method getKey:Object()
        Return Self.getValue()
    End Method
    

    Method getValue:String()
        Return Self.category_CategoryProperties
    End Method
    

    Method getPath:AbPath(categoryHierarchyInterface_l:CategoryHierarchyInterface)
        Local abPathData_l:AbPathData = AbPathData_S.getInstance()
        Local pathStringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local list:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local nextParentCategoryInterface:CategoryInterface = categoryHierarchyInterface_l.getParent()
        If Self <> nextParentCategoryInterface.getProperties() Then
            Local depthIndex:Int = 0
            #jl1
            While nextParentCategoryInterface <> Null
                If nextParentCategoryInterface.getProperties().isRealRoot() Then
                    Exit jl1
                End If
                If nextParentCategoryInterface.getProperties().isRoot() Then
                    list.addAt(0, nextParentCategoryInterface.getPath().toString())
                Else
                    pathStringBuffer.delete_(0, pathStringBuffer.length())
                    list.addAt(0, pathStringBuffer.append(abPathData_l.SEPARATOR).append(nextParentCategoryInterface.getProperties().getValue()).toString())
                End If
                If nextParentCategoryInterface = nextParentCategoryInterface.getHierarchy().getParent() Then
                    Exit jl1
                End If
                nextParentCategoryInterface = nextParentCategoryInterface.getHierarchy().getParent()
                depthIndex :+ 1
                If depthIndex > CategoryProperties_S.jc().MAXDEPTH Then
                    Throw New Exception.jinit_Exception("Probably Major Error")
                End If
            Wend
        End If
        pathStringBuffer.delete_(0, pathStringBuffer.length())
        pathStringBuffer.append(abPathData_l.SEPARATOR).append(Self.getValue())
        Local size:Int = list.size()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            pathStringBuffer.append(String(list.get(index)))
                index :+ 1
            Wend
        End If
        pathStringBuffer.append(abPathData_l.SEPARATOR)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().CATEGORY) Then
            Self.logUtil_t.putF("path = " + pathStringBuffer.toString(), Self, "getPath")
        End If
        Return New AbPath.jinit_AbPath(pathStringBuffer.toString(), StringUtil_S.getInstance().EMPTY_STRING)
    End Method
    

    Method getFileName:String()
        Return ((Self.getValue() + AbPathData_S.getInstance().EXTENSION_SEP) + CategoryData_S.getInstance().UNCRYPTED_EXTENSION)
    End Method
    

    Method getWebAppPath:AbPath()
        Throw New Exception.jinit_Exception("Not Root")
    End Method
    

    Method setValue(value:String)
        Self.category_CategoryProperties = value
    End Method
    

    Method isValid:JBoolean()
        Local returnBoolean:JBoolean = JBoolean_S.jc().FALSE_
        If StringValidationUtil_S.getInstance().isValidRequired(Self.category_CategoryProperties, 1, AbSqlData_S.jc().MAXSTRING) Then
            returnBoolean = JBoolean_S.jc().TRUE_
        End If
        Return returnBoolean
    End Method
    

    Method toHashMap:HashMap()
        Local categoryHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
        categoryHashMap.put(CategoryData_S.getInstance().NAME, Self.category_CategoryProperties)
        Return categoryHashMap
    End Method
    

    Method toVector:BasicArrayList()
        Local categoryVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        categoryVector.add(Self.category_CategoryProperties)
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

Type CategoryProperties_S
    Global jinst:CategoryProperties_S
    Field MAXDEPTH:Int

    Function jc:CategoryProperties_S()
        If jinst = Null Then
            jinst = New CategoryProperties_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.MAXDEPTH = 100
    End Method
End Type

