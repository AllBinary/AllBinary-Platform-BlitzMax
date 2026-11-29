' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.template.customizer.hedges.heading
' juses

Type HeadingData Extends JObject
    

    Method jinit_HeadingData:HeadingData()
        Return Self
    End Method
End Type

Type HeadingData_S
    Global jinst:HeadingData_S
    Field NAME:String

    Function jc:HeadingData_S()
        If jinst = Null Then
            jinst = New HeadingData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "HEADER_NAME"
    End Method
End Type

