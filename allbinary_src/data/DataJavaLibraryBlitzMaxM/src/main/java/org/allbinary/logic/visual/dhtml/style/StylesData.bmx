' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.style
' juses

Type StylesData Extends JObject
    Field NAME:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StylesData()
        Self.NAME = "STYLES_NAME"
    End Method
    

    Method jinit_StylesData:StylesData()
        Self.jfields_StylesData()
        Return Self
    End Method
End Type

Type StylesData_S
    Global jinst:StylesData_S
    Field instance:StylesData

    Function jc:StylesData_S()
        If jinst = Null Then
            jinst = New StylesData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New StylesData.jinit_StylesData()
    End Method
    

    Function getInstance:StylesData()
        Return StylesData_S.jc().instance
    End Function
End Type

