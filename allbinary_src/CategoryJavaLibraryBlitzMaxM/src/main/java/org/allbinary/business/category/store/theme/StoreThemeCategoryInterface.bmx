' Generated Code Do Not Modify
' package org.allbinary.business.category.store.theme
' juses CategoryInterface TableMappingInterface ValidationInterface CompositeTransformInfoInterface ThemeValidation BasicArrayList

Interface StoreThemeCategoryInterface Extends CategoryInterface, TableMappingInterface, ValidationInterface, CompositeTransformInfoInterface
    Method addTheme(themeValidation_l:ThemeValidation)
    Method getThemes:BasicArrayList()
End Interface

Type StoreThemeCategoryInterface_S
    Global jinst:StoreThemeCategoryInterface_S

    Function jc:StoreThemeCategoryInterface_S()
        If jinst = Null Then
            jinst = New StoreThemeCategoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

