' Generated Code Do Not Modify
' package org.allbinary.business.category.store.theme
' juses StoreThemeCategoryPathView ValidationInterface StoreThemeCategoryInterface JBoolean Exception Document Node

Type StoreThemeCategoryPathValidationView Extends StoreThemeCategoryPathView Implements ValidationInterface
    

    Method jinit_StoreThemeCategoryPathValidationView:StoreThemeCategoryPathValidationView(categoryInterface:StoreThemeCategoryInterface)
        Self.jinit_StoreThemeCategoryPathView(StoreThemeCategoryInterface(categoryInterface))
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

Type StoreThemeCategoryPathValidationView_S
    Global jinst:StoreThemeCategoryPathValidationView_S

    Function jc:StoreThemeCategoryPathValidationView_S()
        If jinst = Null Then
            jinst = New StoreThemeCategoryPathValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

