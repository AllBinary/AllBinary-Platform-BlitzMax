' Generated Code Do Not Modify
' package org.allbinary.business.category
' juses CategoryInterface LogUtil CommonStrings CategoryHierarchyInterface CategoryPropertiesInterface BasicArrayListD BasicArrayList JInteger LogConfigTypes LogConfigTypeFactory CategoryHierarchy CategoryPropertiesFactoryInterface Exception AbPath StringUtil RootCategoryPropertiesInterface JBoolean Document Node HashMap StringMaker

Type Category Extends JObject Implements CategoryInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field categoryHierarchyInterface_Category_t:CategoryHierarchyInterface
    Field categoryPropertiesInterface_Category_t:CategoryPropertiesInterface
    Field childCategoryVector_Category:BasicArrayList
    Field typeVector_Category:BasicArrayList
    Field PROPERTIES_Category:JInteger
    Field CATEGORY_Category:JInteger

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Category()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.childCategoryVector_Category = New BasicArrayListD.jinit_BasicArrayListD()
        Self.typeVector_Category = New BasicArrayListD.jinit_BasicArrayListD()
        Self.PROPERTIES_Category = New JInteger.jinit_JInteger(1)
        Self.CATEGORY_Category = New JInteger.jinit_JInteger(0)
    End Method
    

    Method jinit_Category:Category(categoryPropertiesFactoryInterface_l:CategoryPropertiesFactoryInterface)
        Self.jfields_Category()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().CATEGORY) Then
            Self.logUtil_t.putF(Self.commonStrings_t.CONSTRUCTOR, Self, "Category(CategoryPropertiesFactoryInterface)")
        End If
        Self.categoryPropertiesInterface_Category_t = categoryPropertiesFactoryInterface_l.getInstance()
        Self.categoryHierarchyInterface_Category_t = jcast_Category_categoryhierarchyinterface(New CategoryHierarchy.jinit_CategoryHierarchy(Self, Self))
        Self.log()
        Return Self
    End Method
    

    Method jinit_Category:Category(categoryPropertiesFactoryInterface_l:CategoryPropertiesFactoryInterface, level:Int)
        Self.jfields_Category()
        Self.categoryPropertiesInterface_Category_t = categoryPropertiesFactoryInterface_l.getInstance()
        Self.categoryHierarchyInterface_Category_t = jcast_Category_categoryhierarchyinterface(New CategoryHierarchy.jinit_CategoryHierarchy(Self, Self, level))
        Self.log()
        Return Self
    End Method
    

    Method jinit_Category:Category(rootCategoryInterface:CategoryInterface, parentCategoryInterface:CategoryInterface, categoryPropertiesFactoryInterface_l:CategoryPropertiesFactoryInterface)
        Self.jfields_Category()
        Self.categoryPropertiesInterface_Category_t = jcast_Category_categorypropertiesinterface(categoryPropertiesFactoryInterface_l.getInstance())
        Self.categoryHierarchyInterface_Category_t = jcast_Category_categoryhierarchyinterface(New CategoryHierarchy.jinit_CategoryHierarchy(rootCategoryInterface, parentCategoryInterface))
        Self.log()
        Return Self
    End Method
    

    Method getKey:Object()
        Return Self.categoryPropertiesInterface_Category_t.getKey()
    End Method
    

    Method getRootFilePath:AbPath()
        Local rootAbPath:AbPath = New AbPath.jinit_AbPath(Category_S.jc().NOT_ROOT, StringUtil_S.getInstance().EMPTY_STRING)
        Local categoryInterface_l:CategoryInterface = Self.categoryHierarchyInterface_Category_t.getRoot()
        If categoryInterface_l.getProperties().isRoot() Then
            Local rootCategoryPropertiesInterface_l:RootCategoryPropertiesInterface = RootCategoryPropertiesInterface(categoryInterface_l.getProperties())
            rootAbPath = rootCategoryPropertiesInterface_l.getRootFilePath()
        End If
        Return rootAbPath
    End Method
    

    Method getFilePath:AbPath()
        Return New AbPath.jinit_AbPath(Self.getRootFilePath().toString() + Self.getProperties().getPath(Self.getHierarchy()).toString(), Self.getProperties().getFileName())
    End Method
    

    Method getWebAppPath:AbPath()
        Local categoryInterface_l:CategoryInterface = Self.categoryHierarchyInterface_Category_t.getRoot()
        Return categoryInterface_l.getProperties().getWebAppPath()
    End Method
    

    Method getPath:AbPath()
        Return Self.categoryPropertiesInterface_Category_t.getPath(Self.categoryHierarchyInterface_Category_t)
    End Method
    

    Method addChildProperty:Int(categoryPropertiesInterface_l:CategoryPropertiesInterface)
        Self.typeVector_Category.add(Self.PROPERTIES_Category)
        Return Self.childCategoryVector_Category.add(categoryPropertiesInterface_l)
    End Method
    

    Method addChild:Int(categoryInterface_l:CategoryInterface)
        Self.removeDuplicateChild(categoryInterface_l)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().CATEGORY) Then
            Self.logUtil_t.putF("adding", Self, "addChild")
        End If
        Local childCategoryHierarchyInterface:CategoryHierarchyInterface = categoryInterface_l.getHierarchy()
        childCategoryHierarchyInterface.setParent(Self)
        childCategoryHierarchyInterface.setRoot(Self.getHierarchy().getRoot())
        categoryInterface_l.setHierarchy(childCategoryHierarchyInterface)
        Self.typeVector_Category.add(Self.CATEGORY_Category)
        Return Self.childCategoryVector_Category.add(categoryInterface_l)
    End Method
    

    Method getChildNodes:BasicArrayList()
        Return Self.childCategoryVector_Category
    End Method
    

    Method removeChild:Int(categoryInterface_l:CategoryInterface)
        Local removalVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local bool_return:Int = False
        Local size:Int = Self.childCategoryVector_Category.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            If Self.CATEGORY_Category = Self.typeVector_Category.get(index) Then
                Local anyType:Object = Self.childCategoryVector_Category.get(index)
                Local currentCategoryInterface:CategoryInterface = CategoryInterface(anyType)
                If (currentCategoryInterface.getProperties().getValue()).Compare(categoryInterface_l.getProperties().getValue()) = 0 Then
                    removalVector.add(currentCategoryInterface)
                    bool_return = True
                End If
            End If
                index :+ 1
            Wend
        End If
        Self.removal(removalVector)
        Return bool_return
    End Method
    

    Method removal(removalVector:BasicArrayList)
        Local removalSize:Int = removalVector.size()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < removalSize
            Local anyType:Object = removalVector.get(index)
            Local objectIndex:Int = Self.childCategoryVector_Category.indexOf(anyType)
            Self.typeVector_Category.remove(objectIndex)
            Self.childCategoryVector_Category.remove(objectIndex)
                index :+ 1
            Wend
        End If
    End Method
    

    Method removeDuplicateChild:Int(categoryInterface_l:CategoryInterface)
        Local removalVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local bool_return:Int = False
        Local size:Int = Self.childCategoryVector_Category.size()
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            Local anyType:Object = Self.childCategoryVector_Category.get(index)
            If Self.PROPERTIES_Category = Self.typeVector_Category.get(index) Then
                Local categoryPropertiesInterface_l:CategoryPropertiesInterface = jcast_Category_categorypropertiesinterface(anyType)
                If (categoryInterface_l.getProperties().getValue()).Compare(categoryPropertiesInterface_l.getValue()) = 0 Then
                    removalVector.add(categoryPropertiesInterface_l)
                    bool_return = True
                    Exit jl3
                End If
            ElseIf Self.CATEGORY_Category = Self.typeVector_Category.get(index) Then
                Local existingCategoryInterface:CategoryInterface = CategoryInterface(anyType)
                Local categoryPropertiesInterface_l:CategoryPropertiesInterface = existingCategoryInterface.getProperties()
                If (categoryInterface_l.getProperties().getValue()).Compare(categoryPropertiesInterface_l.getValue()) = 0 Then
                    removalVector.add(existingCategoryInterface)
                    bool_return = True
                    Exit jl3
                End If
            End If
                index :+ 1
            Wend
        End If
        Self.removal(removalVector)
        Return bool_return
    End Method
    

    Method isLeaf:Int()
        If Self.childCategoryVector_Category = Null Then
            Throw New Exception.jinit_Exception("Category Error")
        End If
        If Self.childCategoryVector_Category.size() = 0 Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method getProperties:CategoryPropertiesInterface()
        Return Self.categoryPropertiesInterface_Category_t
    End Method
    

    Method setProperties(categoryPropertiesInterface_l:CategoryPropertiesInterface)
        Self.categoryPropertiesInterface_Category_t = categoryPropertiesInterface_l
    End Method
    

    Method getHierarchy:CategoryHierarchyInterface()
        Return Self.categoryHierarchyInterface_Category_t
    End Method
    

    Method setHierarchy(categoryHierarchyInterface_l:CategoryHierarchyInterface)
        Self.categoryHierarchyInterface_Category_t = categoryHierarchyInterface_l
    End Method
    

    Method isValid:JBoolean()
        If (Not Self.categoryPropertiesInterface_Category_t.isValid().booleanValue()) Then
            Return JBoolean_S.jc().FALSE_
        End If
        Local size:Int = Self.childCategoryVector_Category.size()
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < size
            Local anyType:Object = Self.childCategoryVector_Category.get(index)
            If Self.PROPERTIES_Category = Self.typeVector_Category.get(index) Then
                Local categoryPropertiesInterface_l:CategoryPropertiesInterface = jcast_Category_categorypropertiesinterface(anyType)
                If (Not categoryPropertiesInterface_l.isValid().booleanValue()) Then
                    Return JBoolean_S.jc().FALSE_
                End If
            ElseIf Self.CATEGORY_Category = Self.typeVector_Category.get(index) Then
                Local categoryInterface_l:CategoryInterface = CategoryInterface(anyType)
                If (Not categoryInterface_l.isValid().booleanValue()) Then
                    Return JBoolean_S.jc().FALSE_
                End If
            End If
                index :+ 1
            Wend
        End If
        Return JBoolean_S.jc().TRUE_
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
    

    Method toHashMap:HashMap()
        Local categoryHashMap:HashMap = Self.categoryPropertiesInterface_Category_t.toHashMap()
        Return categoryHashMap
    End Method
    

    Method toVector:BasicArrayList()
        Local categoryVector:BasicArrayList = Self.categoryPropertiesInterface_Category_t.toVector()
        categoryVector.add(Self.childCategoryVector_Category)
        Return categoryVector
    End Method
    

    Method log()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().CATEGORY) Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Category Name: ")
            stringBuffer.append(Self.categoryPropertiesInterface_Category_t.getValue())
            stringBuffer.append("~nPath = ")
            stringBuffer.append(Self.getPath().toString())
            stringBuffer.append("~nFile Path: ")
            stringBuffer.append(Self.getFilePath().toString())
            Self.logUtil_t.putF(stringBuffer.toString(), Self, "log()")
        End If
    End Method
End Type

Type Category_S
    Global jinst:Category_S
    Field NOT_ROOT:String

    Function jc:Category_S()
        If jinst = Null Then
            jinst = New Category_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NOT_ROOT = "This is not the root so it has no file path."
    End Method
End Type

Function jcast_Category_categoryhierarchyinterface:CategoryHierarchyInterface(o:Object)
    Return CategoryHierarchyInterface(o)
End Function

Function jcast_Category_categorypropertiesinterface:CategoryPropertiesInterface(o:Object)
    Return CategoryPropertiesInterface(o)
End Function

