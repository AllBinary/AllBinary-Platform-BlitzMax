' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.style.color
' juses

Type ColorsData Extends JObject
    Field NAME:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ColorsData()
        Self.NAME = "COLORS_NAME"
    End Method
    

    Method jinit_ColorsData:ColorsData()
        Self.jfields_ColorsData()
        Return Self
    End Method
End Type

Type ColorsData_S
    Global jinst:ColorsData_S
    Field instance:ColorsData

    Function jc:ColorsData_S()
        If jinst = Null Then
            jinst = New ColorsData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ColorsData.jinit_ColorsData()
    End Method
    

    Function getInstance:ColorsData()
        Return ColorsData_S.jc().instance
    End Function
End Type

