' Generated Code Do Not Modify
' package org.allbinary.business.category.properties.root
' juses AbPath Exception

Interface RootCategoryPropertiesInterface
    Method setRootFilePath(value:AbPath)
    Method getRootFilePath:AbPath()
End Interface

Type RootCategoryPropertiesInterface_S
    Global jinst:RootCategoryPropertiesInterface_S

    Function jc:RootCategoryPropertiesInterface_S()
        If jinst = Null Then
            jinst = New RootCategoryPropertiesInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

