' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.inventory.item.options
' juses BasicDataTableInterface BasicArrayList HashMap

Interface XmlOptionItemsEntityInterface Extends BasicDataTableInterface
    Method delete_(value:String)
    Method insert(values:BasicArrayList)
    Method update(updatedValues:HashMap)
End Interface

Type XmlOptionItemsEntityInterface_S
    Global jinst:XmlOptionItemsEntityInterface_S

    Function jc:XmlOptionItemsEntityInterface_S()
        If jinst = Null Then
            jinst = New XmlOptionItemsEntityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

