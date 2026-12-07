' Generated Code Do Not Modify
' package org.allbinary.business.category.store.theme
' juses DomNodeInterface StoreThemeCategoryInterface StoreThemeCategoryView Node CategoryInterface Document Exception

Type StoreThemeCategoriesView Extends JObject Implements DomNodeInterface
    Field categoryInterface_StoreThemeCategoriesView:StoreThemeCategoryInterface
    

    Method jinit_StoreThemeCategoriesView:StoreThemeCategoriesView(categoryInterface_l:StoreThemeCategoryInterface)
        Self.categoryInterface_StoreThemeCategoriesView = categoryInterface_l
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = New StoreThemeCategoryView.jinit_StoreThemeCategoryView(Self.categoryInterface_StoreThemeCategoriesView).toXmlNode(document_l)
        Local childArray:Object[] = Self.categoryInterface_StoreThemeCategoriesView.getChildNodes().toArray()
        Local size:Int = childArray.Length
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < size
            Local childCategoryInterface:CategoryInterface = jcast_StoreThemeCategoriesView_categoryinterface(childArray[i])
            Local childCategoryNode:Node = New StoreThemeCategoriesView.jinit_StoreThemeCategoriesView(StoreThemeCategoryInterface(childCategoryInterface)).toXmlNode(document_l)
            node_l.appendChild(childCategoryNode)
                i :+ 1
            Wend
        End If
        Return node_l
    End Method
End Type

Type StoreThemeCategoriesView_S
    Global jinst:StoreThemeCategoriesView_S

    Function jc:StoreThemeCategoriesView_S()
        If jinst = Null Then
            jinst = New StoreThemeCategoriesView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_StoreThemeCategoriesView_categoryinterface:CategoryInterface(o:Object)
    Return CategoryInterface(o)
End Function

