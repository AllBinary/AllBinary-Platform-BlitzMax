' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.html.head.meta
' juses

Type HtmlMetaAttributeData Extends JObject
    Field id_HtmlMetaAttributeData:Int
    Field name_HtmlMetaAttributeData:String
    

    Method jinit_HtmlMetaAttributeData:HtmlMetaAttributeData(id:Int, value:String)
        Self.name_HtmlMetaAttributeData = value
        Self.id_HtmlMetaAttributeData = id
        Return Self
    End Method
    

    Method equals:Int(htmlMetaAttributeData_l:HtmlMetaAttributeData)
        If htmlMetaAttributeData_l.id_HtmlMetaAttributeData = Self.id_HtmlMetaAttributeData Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method toString:String()
        Return Self.name_HtmlMetaAttributeData
    End Method
End Type

Type HtmlMetaAttributeData_S
    Global jinst:HtmlMetaAttributeData_S

    Function jc:HtmlMetaAttributeData_S()
        If jinst = Null Then
            jinst = New HtmlMetaAttributeData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

