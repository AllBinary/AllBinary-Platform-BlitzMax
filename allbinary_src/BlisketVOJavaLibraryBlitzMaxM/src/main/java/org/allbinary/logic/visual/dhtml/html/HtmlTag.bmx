' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.html
' juses HashMap StdUtil

Type HtmlTag Extends JObject
    Field otherAttributes:HashMap
    

    Method jinit_HtmlTag:HtmlTag()
        Self.otherAttributes = StdUtil_S.getInstance().createHashMap()
        Return Self
    End Method
    

    Method addAttribute(key:String, value:String)
        Self.otherAttributes.put(key, value)
    End Method
End Type

Type HtmlTag_S
    Global jinst:HtmlTag_S

    Function jc:HtmlTag_S()
        If jinst = Null Then
            jinst = New HtmlTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

