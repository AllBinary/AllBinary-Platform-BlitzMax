' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.item.option
' juses

Type XmlOptionItemData Extends JObject

    Method jinit_XmlOptionItemData:XmlOptionItemData()
        Return Self
    End Method
End Type

Type XmlOptionItemData_S
    Global jinst:XmlOptionItemData_S
    Field XML_FILE_STATUS:String
    Field OPTION_XML_FILE:String

    Function jc:XmlOptionItemData_S()
        If jinst = Null Then
            jinst = New XmlOptionItemData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.XML_FILE_STATUS = "XMLOPTIONITEM_XML_FILE_STATUS"
        Self.OPTION_XML_FILE = "XMLOPTIONITEM_OPTION_XML_FILE"
    End Method
End Type

