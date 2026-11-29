' Generated Code Do Not Modify
' package org.allbinary.logic.visual.theme
' juses

Type ThemesData Extends JObject
    Field NAME:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ThemesData()
        Self.NAME = "THEMES_NAME"
    End Method
    

    Method jinit_ThemesData:ThemesData()
        Self.jfields_ThemesData()
        Return Self
    End Method
End Type

Type ThemesData_S
    Global jinst:ThemesData_S
    Field instance:ThemesData

    Function jc:ThemesData_S()
        If jinst = Null Then
            jinst = New ThemesData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ThemesData.jinit_ThemesData()
    End Method
    

    Function getInstance:ThemesData()
        Return ThemesData_S.jc().instance
    End Function
End Type

