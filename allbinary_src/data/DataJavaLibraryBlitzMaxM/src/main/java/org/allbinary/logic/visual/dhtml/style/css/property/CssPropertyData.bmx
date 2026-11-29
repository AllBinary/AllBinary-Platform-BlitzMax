' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.style.css.property
' juses

Type CssPropertyData Extends JObject
    Field NAME:String
    Field VALUES:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CssPropertyData()
        Self.NAME = "CSS_PROPERTY_NAME"
        Self.VALUES = "CSS_PROPERTY_VALUES"
    End Method
    

    Method jinit_CssPropertyData:CssPropertyData()
        Self.jfields_CssPropertyData()
        Return Self
    End Method
End Type

Type CssPropertyData_S
    Global jinst:CssPropertyData_S
    Field instance:CssPropertyData

    Function jc:CssPropertyData_S()
        If jinst = Null Then
            jinst = New CssPropertyData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CssPropertyData.jinit_CssPropertyData()
    End Method
    

    Function getInstance:CssPropertyData()
        Return CssPropertyData_S.jc().instance
    End Function
End Type

