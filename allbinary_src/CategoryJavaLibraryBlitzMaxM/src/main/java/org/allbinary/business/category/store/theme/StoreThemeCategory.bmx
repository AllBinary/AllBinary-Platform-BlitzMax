' Generated Code Do Not Modify
' package org.allbinary.business.category.store.theme
' juses Category StoreThemeCategoryInterface TransformInfoInterface BasicArrayList BasicArrayListD CategoryPropertiesFactoryInterface Exception CategoryInterface Node DomSearchHelper ThemesData NodeList ThemeData ThemeValidation JBoolean HashMap

Type StoreThemeCategory Extends Category Implements StoreThemeCategoryInterface
    Field transformInfoInterface_StoreThemeCategory_t:TransformInfoInterface
    Field themeVector_StoreThemeCategory:BasicArrayList
    

    Method jinit_StoreThemeCategory:StoreThemeCategory(transformInfoInterface_l:TransformInfoInterface, categoryPropertiesFactoryInterface_l:CategoryPropertiesFactoryInterface, level:Int)
        Self.jinit_Category(categoryPropertiesFactoryInterface_l, level)
        Self.transformInfoInterface_StoreThemeCategory_t = transformInfoInterface_l
        Self.themeVector_StoreThemeCategory = New BasicArrayListD.jinit_BasicArrayListD()
        Return Self
    End Method
    

    Method jinit_StoreThemeCategory:StoreThemeCategory(transformInfoInterface_l:TransformInfoInterface, rootCategoryInterface:CategoryInterface, parentCategoryInterface:CategoryInterface, categoryPropertiesFactoryInterface_l:CategoryPropertiesFactoryInterface)
        Self.jinit_Category(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface_l)
        Self.transformInfoInterface_StoreThemeCategory_t = transformInfoInterface_l
        Self.themeVector_StoreThemeCategory = New BasicArrayListD.jinit_BasicArrayListD()
        Return Self
    End Method
    

    Method jinit_StoreThemeCategory:StoreThemeCategory(transformInfoInterface_l:TransformInfoInterface, node_l:Node, categoryPropertiesFactoryInterface_l:CategoryPropertiesFactoryInterface, level:Int)
        Self.jinit_Category(categoryPropertiesFactoryInterface_l, level)
        Self.transformInfoInterface_StoreThemeCategory_t = transformInfoInterface_l
        Self.themeVector_StoreThemeCategory = New BasicArrayListD.jinit_BasicArrayListD()
        Self.addThemes(node_l)
        Return Self
    End Method
    

    Method jinit_StoreThemeCategory:StoreThemeCategory(transformInfoInterface_l:TransformInfoInterface, node_l:Node, rootCategoryInterface:CategoryInterface, parentCategoryInterface:CategoryInterface, categoryPropertiesFactoryInterface_l:CategoryPropertiesFactoryInterface)
        Self.jinit_Category(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface_l)
        Self.transformInfoInterface_StoreThemeCategory_t = transformInfoInterface_l
        Self.themeVector_StoreThemeCategory = New BasicArrayListD.jinit_BasicArrayListD()
        Self.addThemes(node_l)
        Return Self
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Self.transformInfoInterface_StoreThemeCategory_t
    End Method
    

    Method addThemes(node_l:Node)
        Local themesNode:Node = DomSearchHelper_S.getNode(ThemesData_S.getInstance().NAME, node_l.getChildNodes())
        Local nodeList_l:NodeList = themesNode.getChildNodes()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < nodeList_l.getLength()
            Local themeNode:Node = nodeList_l.item(index)
            If themeNode.getNodeName().compareTo(ThemeData_S.getInstance().NAME) = 0 Then
                Self.themeVector_StoreThemeCategory.add(New ThemeValidation.jinit_ThemeValidation(Self, themeNode))
            End If
                index :+ 1
            Wend
        End If
    End Method
    

    Method addTheme(themeValidation_l:ThemeValidation)
        Self.themeVector_StoreThemeCategory.add(themeValidation_l)
    End Method
    

    Method getThemes:BasicArrayList()
        Return Self.themeVector_StoreThemeCategory
    End Method
    

    Method isValid:JBoolean()
        If (Not Super.isValid().booleanValue()) Then
            Return JBoolean_S.jc().FALSE_
        End If
        Return JBoolean_S.jc().TRUE_
    End Method
    

    Method toHashMap:HashMap()
        Local categoryHashMap:HashMap = Super.toHashMap()
        categoryHashMap.put(ThemesData_S.getInstance().NAME, Self.themeVector_StoreThemeCategory)
        Return categoryHashMap
    End Method
    

    Method toVector:BasicArrayList()
        Local categoryVector:BasicArrayList = Super.toVector()
        Return categoryVector
    End Method
End Type

Type StoreThemeCategory_S
    Global jinst:StoreThemeCategory_S

    Function jc:StoreThemeCategory_S()
        If jinst = Null Then
            jinst = New StoreThemeCategory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

