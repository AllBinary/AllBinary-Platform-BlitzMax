' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.template
' juses

Type XslData Extends JObject
    Field NAME:String
    Field ROOT_IMPORT_URI:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_XslData()
        Self.NAME = "XSL_NAME"
        Self.ROOT_IMPORT_URI = "ROOT_IMPORT_URI"
    End Method
    

    Method jinit_XslData:XslData()
        Self.jfields_XslData()
        Return Self
    End Method
End Type

Type XslData_S
    Global jinst:XslData_S
    Field instance:XslData

    Function jc:XslData_S()
        If jinst = Null Then
            jinst = New XslData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New XslData.jinit_XslData()
    End Method
    

    Function getInstance:XslData()
        Return XslData_S.jc().instance
    End Function
End Type

