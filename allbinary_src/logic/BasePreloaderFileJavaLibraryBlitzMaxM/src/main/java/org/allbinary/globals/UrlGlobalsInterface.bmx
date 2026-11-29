' Generated Code Do Not Modify
' package org.allbinary.globals
' juses StringUtil Exception

Type UrlGlobalsInterface Extends JObject

    Method jinit_UrlGlobalsInterface:UrlGlobalsInterface()
        Return Self
    End Method
    

    Method getMainPath:String()
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method getTestHtmlPath:String()
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method getWebappPath:String()
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method isTestingMode:Int()
        Return False
    End Method
End Type

Type UrlGlobalsInterface_S
    Global jinst:UrlGlobalsInterface_S

    Function jc:UrlGlobalsInterface_S()
        If jinst = Null Then
            jinst = New UrlGlobalsInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

