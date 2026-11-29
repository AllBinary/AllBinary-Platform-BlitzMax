' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.style.css.property
' juses

Type CssPropertyValueData Extends JObject
    Field NAME:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CssPropertyValueData()
        Self.NAME = "CSS_PROPERTY_VALUE"
    End Method
    

    Method jinit_CssPropertyValueData:CssPropertyValueData()
        Self.jfields_CssPropertyValueData()
        Return Self
    End Method
End Type

Type CssPropertyValueData_S
    Global jinst:CssPropertyValueData_S
    Field instance:CssPropertyValueData

    Function jc:CssPropertyValueData_S()
        If jinst = Null Then
            jinst = New CssPropertyValueData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CssPropertyValueData.jinit_CssPropertyValueData()
    End Method
    

    Function getInstance:CssPropertyValueData()
        Return CssPropertyValueData_S.jc().instance
    End Function
End Type

