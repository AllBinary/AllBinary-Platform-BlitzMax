' Generated Code Do Not Modify
' package org.allbinary.business.category.store.theme
' juses StoreThemeCategoryView ValidationInterface StoreThemeCategoryInterface JBoolean Exception Document Node

Type StoreThemeCategoryValidationView Extends StoreThemeCategoryView Implements ValidationInterface
    

    Method jinit_StoreThemeCategoryValidationView:StoreThemeCategoryValidationView(categoryInterface:StoreThemeCategoryInterface)
        Self.jinit_StoreThemeCategoryView(StoreThemeCategoryInterface(categoryInterface))
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Return JBoolean_S.jc().TRUE_
    End Method
    

    Method toValidationInfoDoc:Document()
        Return Null
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Return Null
    End Method
    

    Method validationInfo:String()
        Return "Error"
    End Method
End Type

Type StoreThemeCategoryValidationView_S
    Global jinst:StoreThemeCategoryValidationView_S

    Function jc:StoreThemeCategoryValidationView_S()
        If jinst = Null Then
            jinst = New StoreThemeCategoryValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

