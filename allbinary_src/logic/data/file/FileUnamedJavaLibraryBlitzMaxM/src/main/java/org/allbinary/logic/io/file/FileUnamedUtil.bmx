' Generated Code Do Not Modify
' package org.allbinary.logic.io.file
' juses CommonSeps

Type FileUnamedUtil Extends JObject
    Field commonSeps_FileUnamedUtil_t:CommonSeps

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_FileUnamedUtil()
        Self.commonSeps_FileUnamedUtil_t = CommonSeps_S.getInstance()
    End Method

    Method jinit_FileUnamedUtil:FileUnamedUtil()
        Self.jfields_FileUnamedUtil()
        Return Self
    End Method
    

    Method process:String(string__l:String)
        Local simplifiedString:String = (string__l).ToLower()
        simplifiedString = (simplifiedString).Replace(Self.commonSeps_FileUnamedUtil_t.SPACE, Self.commonSeps_FileUnamedUtil_t.UNDERSCORE)
        simplifiedString = (simplifiedString).Replace(Self.commonSeps_FileUnamedUtil_t.DASH, Self.commonSeps_FileUnamedUtil_t.UNDERSCORE)
        Return simplifiedString
    End Method
End Type

Type FileUnamedUtil_S
    Global jinst:FileUnamedUtil_S
    Field instance:FileUnamedUtil

    Function jc:FileUnamedUtil_S()
        If jinst = Null Then
            jinst = New FileUnamedUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New FileUnamedUtil.jinit_FileUnamedUtil()
    End Method
    

    Function getInstance:FileUnamedUtil()
        Return FileUnamedUtil_S.jc().instance
    End Function
End Type

