' Generated Code Do Not Modify
' package org.allbinary.business.page
' juses

Type PageData Extends JObject
    Field NAME:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PageData()
        Self.NAME = "PAGE_NAME"
    End Method
    

    Method jinit_PageData:PageData()
        Self.jfields_PageData()
        Return Self
    End Method
End Type

Type PageData_S
    Global jinst:PageData_S
    Field instance:PageData

    Function jc:PageData_S()
        If jinst = Null Then
            jinst = New PageData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PageData.jinit_PageData()
    End Method
    

    Function getInstance:PageData()
        Return PageData_S.jc().instance
    End Function
End Type

