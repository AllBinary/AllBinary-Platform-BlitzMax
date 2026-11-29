' Generated Code Do Not Modify
' package org.allbinary.business.category.hierarchy
' juses CategoryInterface

Interface CategoryHierarchyInterface
    Method getLevel:Int()
    Method getLevelString:String()
    Method getRoot:CategoryInterface()
    Method getParent:CategoryInterface()
    Method setLevel(level:Int)
    Method setRoot(categoryInterface_l:CategoryInterface)
    Method setParent(categoryInterface_l:CategoryInterface)
End Interface

Type CategoryHierarchyInterface_S
    Global jinst:CategoryHierarchyInterface_S

    Function jc:CategoryHierarchyInterface_S()
        If jinst = Null Then
            jinst = New CategoryHierarchyInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

