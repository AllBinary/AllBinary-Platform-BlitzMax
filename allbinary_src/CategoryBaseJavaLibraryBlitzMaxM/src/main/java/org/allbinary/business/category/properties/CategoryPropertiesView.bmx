' Generated Code Do Not Modify
' package org.allbinary.business.category.properties
' juses DomNodeInterface CategoryPropertiesInterface CategoryData Node Element Document Exception

Type CategoryPropertiesView Extends JObject Implements DomNodeInterface
    Field categoryPropertiesInterface_t:CategoryPropertiesInterface
    

    Method jinit_CategoryPropertiesView:CategoryPropertiesView(categoryPropertiesInterface_l:CategoryPropertiesInterface)
        Self.categoryPropertiesInterface_t = categoryPropertiesInterface_l
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local categoryNode:Node = document_l.createElement(CategoryData_S.getInstance().NAME)
        Local newCategoryNode:Element = Element(categoryNode)
        newCategoryNode.setAttribute(CategoryData_S.getInstance().LABEL, Self.categoryPropertiesInterface_t.getValue())
        Return categoryNode
    End Method
End Type

Type CategoryPropertiesView_S
    Global jinst:CategoryPropertiesView_S

    Function jc:CategoryPropertiesView_S()
        If jinst = Null Then
            jinst = New CategoryPropertiesView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

