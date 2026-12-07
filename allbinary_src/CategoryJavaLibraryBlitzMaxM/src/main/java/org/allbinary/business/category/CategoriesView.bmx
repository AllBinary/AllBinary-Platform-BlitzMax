' Generated Code Do Not Modify
' package org.allbinary.business.category
' juses DomNodeInterface CategoryInterface CategoryView Node Document Exception

Type CategoriesView Extends JObject Implements DomNodeInterface
    Field categoryInterface_CategoriesView_t:CategoryInterface
    

    Method jinit_CategoriesView:CategoriesView(categoryInterface_l:CategoryInterface)
        Self.categoryInterface_CategoriesView_t = categoryInterface_l
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = New CategoryView.jinit_CategoryView(Self.categoryInterface_CategoriesView_t).toXmlNode(document_l)
        Local childArray:Object[] = Self.categoryInterface_CategoriesView_t.getChildNodes().toArray()
        Local size:Int = childArray.Length
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < size
            Local childCategoryInterface:CategoryInterface = jcast_CategoriesView_categoryinterface(childArray[i])
            Local childCategoryNode:Node = New CategoriesView.jinit_CategoriesView(childCategoryInterface).toXmlNode(document_l)
            node_l.appendChild(childCategoryNode)
                i :+ 1
            Wend
        End If
        Return node_l
    End Method
End Type

Type CategoriesView_S
    Global jinst:CategoriesView_S

    Function jc:CategoriesView_S()
        If jinst = Null Then
            jinst = New CategoriesView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_CategoriesView_categoryinterface:CategoryInterface(o:Object)
    Return CategoryInterface(o)
End Function

