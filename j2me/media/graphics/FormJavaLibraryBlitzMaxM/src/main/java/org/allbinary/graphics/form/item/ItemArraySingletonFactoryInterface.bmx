' Generated Code Do Not Modify
' package org.allbinary.graphics.form.item
' juses ABCustomItem Exception

Interface ItemArraySingletonFactoryInterface
    Method getItems:ABCustomItem[]()
End Interface

Type ItemArraySingletonFactoryInterface_S
    Global jinst:ItemArraySingletonFactoryInterface_S

    Function jc:ItemArraySingletonFactoryInterface_S()
        If jinst = Null Then
            jinst = New ItemArraySingletonFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

