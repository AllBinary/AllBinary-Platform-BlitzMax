' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.style.css.property.font
' juses CssPropertyView CssProperty FontFamilyData Node Exception

Type FontFamilyView Extends CssPropertyView
    

    Method jinit_FontFamilyView:FontFamilyView()
        Self.jinit_CssPropertyView(New CssProperty.jinit_CssProperty(FontFamilyData_S.getInstance().VALUE))
        Return Self
    End Method
    

    Method jinit_FontFamilyView:FontFamilyView(node_l:Node)
        Self.jinit_CssPropertyView(New CssProperty.jinit_CssProperty(node_l))
        Return Self
    End Method
End Type

Type FontFamilyView_S
    Global jinst:FontFamilyView_S

    Function jc:FontFamilyView_S()
        If jinst = Null Then
            jinst = New FontFamilyView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

