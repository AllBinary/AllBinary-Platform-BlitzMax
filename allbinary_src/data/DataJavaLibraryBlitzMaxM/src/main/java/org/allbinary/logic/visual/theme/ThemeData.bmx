' Generated Code Do Not Modify
' package org.allbinary.logic.visual.theme
' juses

Type ThemeData Extends JObject
    Field NAME:String
    Field PATH:String
    Field PREVIEW_IMAGE_NAME:String
    Field PREVIEW_IMAGE_PATH:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ThemeData()
        Self.NAME = "THEME_NAME"
        Self.PATH = "THEME_PATH"
        Self.PREVIEW_IMAGE_NAME = "THEME_PREVIEW_IMAGE_NAME"
        Self.PREVIEW_IMAGE_PATH = "THEME_PREVIEW_IMAGE_PATH"
    End Method
    

    Method jinit_ThemeData:ThemeData()
        Self.jfields_ThemeData()
        Return Self
    End Method
End Type

Type ThemeData_S
    Global jinst:ThemeData_S
    Field instance:ThemeData

    Function jc:ThemeData_S()
        If jinst = Null Then
            jinst = New ThemeData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ThemeData.jinit_ThemeData()
    End Method
    

    Function getInstance:ThemeData()
        Return ThemeData_S.jc().instance
    End Function
End Type

