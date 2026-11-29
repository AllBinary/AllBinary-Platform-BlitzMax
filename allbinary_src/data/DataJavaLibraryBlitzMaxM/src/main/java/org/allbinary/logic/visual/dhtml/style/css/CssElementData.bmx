' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.style.css
' juses

Type CssElementData Extends JObject
    Field NAME:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CssElementData()
        Self.NAME = "CSS_ELEMENT_NAME"
    End Method
    

    Method jinit_CssElementData:CssElementData()
        Self.jfields_CssElementData()
        Return Self
    End Method
End Type

Type CssElementData_S
    Global jinst:CssElementData_S
    Field instance:CssElementData

    Function jc:CssElementData_S()
        If jinst = Null Then
            jinst = New CssElementData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CssElementData.jinit_CssElementData()
    End Method
    

    Function getInstance:CssElementData()
        Return CssElementData_S.jc().instance
    End Function
End Type

