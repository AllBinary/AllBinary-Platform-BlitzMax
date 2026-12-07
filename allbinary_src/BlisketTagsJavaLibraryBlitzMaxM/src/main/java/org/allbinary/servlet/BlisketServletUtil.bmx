' Generated Code Do Not Modify
' package org.allbinary.servlet
' juses AppUrlGlobals AbPathData URLGLOBALS WebappClassLoaderInfo HttpServletRequest

Type BlisketServletUtil Extends JObject

    Method jinit_BlisketServletUtil:BlisketServletUtil()
        Return Self
    End Method
    

    Method init(request:HttpServletRequest)
        Local urlGlobals_l:AppUrlGlobals = New AppUrlGlobals.jinit_AppUrlGlobals()
        urlGlobals_l.setWebappPath(request.getServletContext().getRealPath(AbPathData_S.getInstance().SEPARATOR))
        URLGLOBALS_S.init(urlGlobals_l)
        WebappClassLoaderInfo_S.setLoader(ClassLoader_S.getSystemClassLoader())
    End Method
End Type

Type BlisketServletUtil_S
    Global jinst:BlisketServletUtil_S
    Field instance:BlisketServletUtil

    Function jc:BlisketServletUtil_S()
        If jinst = Null Then
            jinst = New BlisketServletUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BlisketServletUtil.jinit_BlisketServletUtil()
    End Method
    

    Function getInstance:BlisketServletUtil()
        Return BlisketServletUtil_S.jc().instance
    End Function
End Type

