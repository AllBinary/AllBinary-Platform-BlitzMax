' Generated Code Do Not Modify
' package org.allbinary.data.tree.category
' juses CategoryModifierTreeInterface Document CategoryInterface

Interface CategoryLoaderInterface Extends CategoryModifierTreeInterface
    Method getDoc:Document(categoryInterface_l:CategoryInterface)
    Method get:CategoryInterface(categoryInterface_l:CategoryInterface)
    Method getAll:CategoryInterface(categoryInterface_l:CategoryInterface)
End Interface

Type CategoryLoaderInterface_S
    Global jinst:CategoryLoaderInterface_S

    Function jc:CategoryLoaderInterface_S()
        If jinst = Null Then
            jinst = New CategoryLoaderInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

