' Generated Code Do Not Modify
' package org.allbinary.business.category.store.theme
' juses CategoryView DomNodeInterface StoreThemeCategoryInterface Node ThemeValidation Arrays ThemeComparator Document Exception

Type StoreThemeCategoryView Extends CategoryView
    

    Method jinit_StoreThemeCategoryView:StoreThemeCategoryView(categoryInterface:StoreThemeCategoryInterface)
        Self.jinit_CategoryView(StoreThemeCategoryInterface(categoryInterface))
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = Super.toXmlNode(document_l)
        Local storeThemeCategoryInterface_l:StoreThemeCategoryInterface = StoreThemeCategoryInterface(Self.getCategoryInterface())
        Local themeValidationArray:ThemeValidation[] = ThemeValidation[](storeThemeCategoryInterface_l.getThemes().toArray())
        Arrays_S.sort(themeValidationArray, New ThemeComparator.jinit_ThemeComparator())
        Local size:Int = themeValidationArray.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local themeValidation_l:ThemeValidation = ThemeValidation(themeValidationArray[index])
            node_l.appendChild(themeValidation_l.toXmlNode(document_l))
                index :+ 1
            Wend
        End If
        Return node_l
    End Method
End Type

Type StoreThemeCategoryView_S
    Global jinst:StoreThemeCategoryView_S

    Function jc:StoreThemeCategoryView_S()
        If jinst = Null Then
            jinst = New StoreThemeCategoryView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

