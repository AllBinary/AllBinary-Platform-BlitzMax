' Generated Code Do Not Modify
' package org.allbinary.business.category.store.theme
' juses CategoryView DomNodeInterface StoreThemeCategoryInterface Node ThemeValidation ThemePropertiesView ThemeInterface Document Exception

Type StoreThemeCategoryPathView Extends CategoryView
    

    Method jinit_StoreThemeCategoryPathView:StoreThemeCategoryPathView(categoryInterface:StoreThemeCategoryInterface)
        Self.jinit_CategoryView(StoreThemeCategoryInterface(categoryInterface))
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = Super.toXmlNode(document_l)
        Local storeThemeCategoryInterface_l:StoreThemeCategoryInterface = StoreThemeCategoryInterface(Self.getCategoryInterface())
        Local themeArray:Object[] = storeThemeCategoryInterface_l.getThemes().toArray()
        Local size:Int = themeArray.Length
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < size
            Local themeValidation_l:ThemeValidation = ThemeValidation(themeArray[i])
            Local domNodeInterface_l:DomNodeInterface = DomNodeInterface(New ThemePropertiesView.jinit_ThemePropertiesView(ThemeInterface(themeValidation_l)))
            node_l.appendChild(domNodeInterface_l.toXmlNode(document_l))
                i :+ 1
            Wend
        End If
        Return node_l
    End Method
End Type

Type StoreThemeCategoryPathView_S
    Global jinst:StoreThemeCategoryPathView_S

    Function jc:StoreThemeCategoryPathView_S()
        If jinst = Null Then
            jinst = New StoreThemeCategoryPathView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

