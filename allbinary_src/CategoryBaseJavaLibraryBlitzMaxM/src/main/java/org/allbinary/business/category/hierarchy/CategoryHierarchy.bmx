' Generated Code Do Not Modify
' package org.allbinary.business.category.hierarchy
' juses CategoryHierarchyInterface CategoryInterface StringUtil CategoryData JInteger HashMap

Type CategoryHierarchy Extends JObject Implements CategoryHierarchyInterface
    Field rootCategoryInterface_CategoryHierarchy:CategoryInterface
    Field parentCategoryInterface_CategoryHierarchy:CategoryInterface
    Field level_CategoryHierarchy:Int
    

    Method jinit_CategoryHierarchy:CategoryHierarchy(rootCategoryInterface:CategoryInterface, parentCategoryInterface:CategoryInterface)
        Self.level_CategoryHierarchy = 0
        Self.setRoot(rootCategoryInterface)
        Self.setParent(parentCategoryInterface)
        Return Self
    End Method
    

    Method jinit_CategoryHierarchy:CategoryHierarchy(rootCategoryInterface:CategoryInterface, parentCategoryInterface:CategoryInterface, level:Int)
        Self.level_CategoryHierarchy = level
        Self.setRoot(rootCategoryInterface)
        Self.setParent(parentCategoryInterface)
        Return Self
    End Method
    

    Method jinit_CategoryHierarchy:CategoryHierarchy(rootCategoryInterface:CategoryInterface, parentCategoryInterface:CategoryInterface, categoryPropertiesHashMap:HashMap)
        Local levelString:String = StringUtil_S.getInstance().getNonNull(String(categoryPropertiesHashMap.get(CategoryData_S.getInstance().LEVEL)))
        Self.level_CategoryHierarchy = JInteger_S.valueOf(levelString).intValue()
        Self.setRoot(rootCategoryInterface)
        Self.setParent(parentCategoryInterface)
        Return Self
    End Method
    

    Method getLevel:Int()
        Return Self.level_CategoryHierarchy
    End Method
    

    Method getLevelString:String()
        Return JInteger_S.toString(Self.level_CategoryHierarchy)
    End Method
    

    Method setLevel(level:Int)
        Self.level_CategoryHierarchy = level
    End Method
    

    Method setParent(categoryInterface_l:CategoryInterface)
        Self.parentCategoryInterface_CategoryHierarchy = categoryInterface_l
    End Method
    

    Method setRoot(categoryInterface_l:CategoryInterface)
        Self.rootCategoryInterface_CategoryHierarchy = categoryInterface_l
    End Method
    

    Method getRoot:CategoryInterface()
        Return Self.rootCategoryInterface_CategoryHierarchy
    End Method
    

    Method getParent:CategoryInterface()
        Return Self.parentCategoryInterface_CategoryHierarchy
    End Method
End Type

Type CategoryHierarchy_S
    Global jinst:CategoryHierarchy_S

    Function jc:CategoryHierarchy_S()
        If jinst = Null Then
            jinst = New CategoryHierarchy_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

