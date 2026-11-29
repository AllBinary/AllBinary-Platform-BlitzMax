' Generated Code Do Not Modify
' package org.allbinary.data.tree.category
' juses CategoryInterface

Interface CategoryModifierTreeInterface
    Method insert(parentCategoryInterface:CategoryInterface, newChildCategoryInterface:CategoryInterface)
    Method delete_(parentCategoryInterface:CategoryInterface, newChildCategoryInterface:CategoryInterface)
End Interface

Type CategoryModifierTreeInterface_S
    Global jinst:CategoryModifierTreeInterface_S

    Function jc:CategoryModifierTreeInterface_S()
        If jinst = Null Then
            jinst = New CategoryModifierTreeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

