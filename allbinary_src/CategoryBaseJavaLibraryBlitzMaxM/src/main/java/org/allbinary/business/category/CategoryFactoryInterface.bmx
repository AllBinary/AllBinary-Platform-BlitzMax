' Generated Code Do Not Modify
' package org.allbinary.business.category
' juses CategoryInterface AbPath Node HashMap

Interface CategoryFactoryInterface
    Method getRootInstance:CategoryInterface()
    Method getRootInstance:CategoryInterface(categoryPath:AbPath)
    Method getRootInstanceFromNode:CategoryInterface(node_l:Node)
    Method getInstance:CategoryInterface(rootCategoryInterface:CategoryInterface, parentCategoryInterface:CategoryInterface, name:String)
    Method getInstance:CategoryInterface(rootCategoryInterface:CategoryInterface, parentCategoryInterface:CategoryInterface, node_l:Node)
    Method getInstance:CategoryInterface(rootCategoryInterface:CategoryInterface, parentCategoryInterface:CategoryInterface, categoryPropertiesHashMap:HashMap)
End Interface

Type CategoryFactoryInterface_S
    Global jinst:CategoryFactoryInterface_S

    Function jc:CategoryFactoryInterface_S()
        If jinst = Null Then
            jinst = New CategoryFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

