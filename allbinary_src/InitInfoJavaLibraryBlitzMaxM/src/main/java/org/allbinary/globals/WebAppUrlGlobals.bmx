' Generated Code Do Not Modify
' package org.allbinary.globals
' juses UrlGlobalsInterface InitInfo StringValidationUtil Exception

Type WebAppUrlGlobals Extends UrlGlobalsInterface
    Field path_WebAppUrlGlobals:String
    Field isWebappPathSet_WebAppUrlGlobals:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WebAppUrlGlobals()
        Self.isWebappPathSet_WebAppUrlGlobals = False
    End Method

    Method jinit_WebAppUrlGlobals:WebAppUrlGlobals()
        Self.jinit_UrlGlobalsInterface()
        Self.jfields_WebAppUrlGlobals()
        Return Self
    End Method
    

    Method isTestingMode:Int()
        Return InitInfo_S.getInstance().isTesting()
    End Method
    

    Method getWebappPath:String()
        Return Self.path_WebAppUrlGlobals
    End Method
    

    Method setWebappPath(path:String)
        path = path
        Self.isWebappPathSet_WebAppUrlGlobals = True
    End Method
    

    Method getTestHtmlPath:String()
        Return InitInfo_S.getInstance().getTestHtmlPath()
    End Method
    

    Method getMainPath:String()
        Local mainPath:String = InitInfo_S.getInstance().getMainPath()
        If (Not StringValidationUtil_S.getInstance().isEmpty(mainPath)) Then
            Return mainPath
        ElseIf Self.isWebappPathSet_WebAppUrlGlobals Then
            Return Self.getWebappPath()
        Else
            Throw New Exception.jinit_Exception("Webapp Path is not set")
        End If
        Return ""
    End Method
End Type

Type WebAppUrlGlobals_S
    Global jinst:WebAppUrlGlobals_S

    Function jc:WebAppUrlGlobals_S()
        If jinst = Null Then
            jinst = New WebAppUrlGlobals_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

