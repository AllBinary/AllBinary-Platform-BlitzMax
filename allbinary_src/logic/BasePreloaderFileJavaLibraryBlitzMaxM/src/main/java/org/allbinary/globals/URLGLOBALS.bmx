' Generated Code Do Not Modify
' package org.allbinary.globals
' juses AppUrlGlobals UrlGlobalsInterface Exception

Type URLGLOBALS Extends JObject

    Method jinit_URLGLOBALS:URLGLOBALS()
        Return Self
    End Method
End Type

Type URLGLOBALS_S
    Global jinst:URLGLOBALS_S
    Field urlGlobalsInterface_t:UrlGlobalsInterface

    Function jc:URLGLOBALS_S()
        If jinst = Null Then
            jinst = New URLGLOBALS_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.urlGlobalsInterface_t = AppUrlGlobals_S.jc().NULL_APP_URL_GLOBALS
    End Method
    

    Function init(urlGlobalsInterface_l:UrlGlobalsInterface)
        URLGLOBALS_S.jc().urlGlobalsInterface_t = urlGlobalsInterface_l
    End Function
    

    Function isTestingMode:Int()
        Return URLGLOBALS_S.jc().urlGlobalsInterface_t.isTestingMode()
    End Function
    

    Function getWebappPath:String()
        Return URLGLOBALS_S.jc().urlGlobalsInterface_t.getWebappPath()
    End Function
    

    Function getTestHtmlPath:String()
        Return URLGLOBALS_S.jc().urlGlobalsInterface_t.getTestHtmlPath()
    End Function
    

    Function getMainPath:String()
        Return URLGLOBALS_S.jc().urlGlobalsInterface_t.getMainPath()
    End Function
End Type

