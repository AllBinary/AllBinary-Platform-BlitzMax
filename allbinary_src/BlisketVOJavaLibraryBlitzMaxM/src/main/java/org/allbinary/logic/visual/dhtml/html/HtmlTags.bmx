' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.html
' juses BasicArrayList BasicArrayListD HtmlTag

Type HtmlTags Extends JObject
    Field htmlTagVector_HtmlTags:BasicArrayList
    

    Method jinit_HtmlTags:HtmlTags()
        Self.htmlTagVector_HtmlTags = New BasicArrayListD.jinit_BasicArrayListD()
        Return Self
    End Method
    

    Method get:HtmlTag(index:Int)
        Return HtmlTag(Self.htmlTagVector_HtmlTags.get(index))
    End Method
    

    Method add(htmlTag_l:HtmlTag)
        Self.htmlTagVector_HtmlTags.add(htmlTag_l)
    End Method
    

    Method size:Int()
        Return Self.htmlTagVector_HtmlTags.size()
    End Method
End Type

Type HtmlTags_S
    Global jinst:HtmlTags_S

    Function jc:HtmlTags_S()
        If jinst = Null Then
            jinst = New HtmlTags_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

