' Generated Code Do Not Modify
' package org.allbinary.globals
' juses UrlGlobalsInterface StringUtil Exception

Type AppUrlGlobals Extends UrlGlobalsInterface
    Field path_AppUrlGlobals:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AppUrlGlobals()
        Self.path_AppUrlGlobals = StringUtil_S.getInstance().EMPTY_STRING
    End Method

    Method jinit_AppUrlGlobals:AppUrlGlobals()
        Self.jinit_UrlGlobalsInterface()
        Self.jfields_AppUrlGlobals()
        Return Self
    End Method
    

    Method isTestingMode:Int()
        Return False
    End Method
    

    Method getWebappPath:String()
        Return Self.path_AppUrlGlobals
    End Method
    

    Method setWebappPath(path:String)
        Self.path_AppUrlGlobals = path
        If (Not ((Self.path_AppUrlGlobals).EndsWith("\") Or (Self.path_AppUrlGlobals).EndsWith("/"))) Then
            Self.path_AppUrlGlobals = Self.path_AppUrlGlobals + "\"
        End If
    End Method
    

    Method getTestHtmlPath:String()
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method getMainPath:String()
        Return Self.path_AppUrlGlobals
    End Method
End Type

Type AppUrlGlobals_S
    Global jinst:AppUrlGlobals_S
    Field NULL_APP_URL_GLOBALS:AppUrlGlobals

    Function jc:AppUrlGlobals_S()
        If jinst = Null Then
            jinst = New AppUrlGlobals_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_APP_URL_GLOBALS = New AppUrlGlobals.jinit_AppUrlGlobals()
    End Method
End Type

