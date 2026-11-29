' Generated Code Do Not Modify
' package org.allbinary.globals
' juses

Type UrlGlobalsData Extends JObject
    

    Method jinit_UrlGlobalsData:UrlGlobalsData()
        Return Self
    End Method
End Type

Type UrlGlobalsData_S
    Global jinst:UrlGlobalsData_S
    Field NAME:String
    Field WEBAPPPATH:String
    Field TESTINGMODE:String
    Field TESTINGHTMLPATH:String
    Field MAINPATH:String

    Function jc:UrlGlobalsData_S()
        If jinst = Null Then
            jinst = New UrlGlobalsData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "URLGLOBALS_NAME"
        Self.WEBAPPPATH = "URLGLOBALS_WEBAPPPATH"
        Self.TESTINGMODE = "URLGLOBALS_TESTINGMODE"
        Self.TESTINGHTMLPATH = "URLGLOBALS_TESTINGHTMLPATH"
        Self.MAINPATH = "URLGLOBALS_MAINPATH"
    End Method
End Type

