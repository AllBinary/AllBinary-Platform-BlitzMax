' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.style.color
' juses

Type ColorData Extends JObject
    Field NAME:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ColorData()
        Self.NAME = "COLOR_NAME"
    End Method
    

    Method jinit_ColorData:ColorData()
        Self.jfields_ColorData()
        Return Self
    End Method
End Type

Type ColorData_S
    Global jinst:ColorData_S
    Field instance:ColorData

    Function jc:ColorData_S()
        If jinst = Null Then
            jinst = New ColorData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ColorData.jinit_ColorData()
    End Method
    

    Function getInstance:ColorData()
        Return ColorData_S.jc().instance
    End Function
End Type

