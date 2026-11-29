' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.html.input
' juses

Type HtmlHiddenInput Extends JObject
    

    Method jinit_HtmlHiddenInput:HtmlHiddenInput()
        Return Self
    End Method
End Type

Type HtmlHiddenInput_S
    Global jinst:HtmlHiddenInput_S

    Function jc:HtmlHiddenInput_S()
        If jinst = Null Then
            jinst = New HtmlHiddenInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

