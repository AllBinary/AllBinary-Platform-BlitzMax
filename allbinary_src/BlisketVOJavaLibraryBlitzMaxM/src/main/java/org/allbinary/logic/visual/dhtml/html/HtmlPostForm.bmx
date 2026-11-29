' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.html
' juses HtmlForm

Type HtmlPostForm Extends HtmlForm
    

    Method jinit_HtmlPostForm:HtmlPostForm(action:String)
        Self.jinit_HtmlForm(action)
        Self.setPost()
        Return Self
    End Method
End Type

Type HtmlPostForm_S
    Global jinst:HtmlPostForm_S

    Function jc:HtmlPostForm_S()
        If jinst = Null Then
            jinst = New HtmlPostForm_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

