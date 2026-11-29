' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.template.customizer.includes.globals
' juses

Type GlobalsData Extends JObject
    

    Method jinit_GlobalsData:GlobalsData()
        Return Self
    End Method
End Type

Type GlobalsData_S
    Global jinst:GlobalsData_S
    Field NAME:String

    Function jc:GlobalsData_S()
        If jinst = Null Then
            jinst = New GlobalsData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "GLOBALS_NAME"
    End Method
End Type

