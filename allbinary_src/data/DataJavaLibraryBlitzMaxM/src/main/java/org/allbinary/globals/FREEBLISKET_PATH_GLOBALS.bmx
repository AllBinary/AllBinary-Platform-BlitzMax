' Generated Code Do Not Modify
' package org.allbinary.globals
' juses AbPathData StringMaker

Type FREEBLISKET_PATH_GLOBALS Extends JObject
    Field INSTALLPATH:String
    Field XSLPATH:String
    Field TEMPLATEPATH:String
    Field STYLEPATH:String
    Field THEMEPATH:String
    Field DBINITPATH:String
    Field LINEDATAPATH:String
    Field CONFIGURATIONPATH:String
    Field USERCONFIGURATIONPATH:String
    Field CONTEXTCONFIGURATIONPATH:String
    Field LICENSEERRORPAGE:String
    Field ERRORPAGE:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_FREEBLISKET_PATH_GLOBALS()
        Self.TEMPLATEPATH = "template" + AbPathData_S.getInstance().SEPARATOR
        Self.STYLEPATH = (Self.TEMPLATEPATH + "style") + AbPathData_S.getInstance().SEPARATOR
        Self.THEMEPATH = (Self.STYLEPATH + "theme") + AbPathData_S.getInstance().SEPARATOR
        Self.DBINITPATH = (PATH_GLOBALS_S.getInstance().INIT_PATH + "db") + AbPathData_S.getInstance().SEPARATOR
        Self.LINEDATAPATH = (PATH_GLOBALS_S.getInstance().INIT_PATH + "lineData") + AbPathData_S.getInstance().SEPARATOR
        Self.LICENSEERRORPAGE = "LicensingError.jsp"
        Self.ERRORPAGE = "Error.jsp"
    End Method
    

    Method jinit_FREEBLISKET_PATH_GLOBALS:FREEBLISKET_PATH_GLOBALS()
        Self.jfields_FREEBLISKET_PATH_GLOBALS()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("install")
        stringBuffer.append(AbPathData_S.getInstance().SEPARATOR)
        Self.INSTALLPATH = stringBuffer.toString()
        stringBuffer.delete_(0, stringBuffer.length())
        stringBuffer.append(PATH_GLOBALS_S.getInstance().INIT_PATH)
        stringBuffer.append("views")
        stringBuffer.append(AbPathData_S.getInstance().SEPARATOR)
        Self.XSLPATH = stringBuffer.toString()
        stringBuffer.delete_(0, stringBuffer.length())
        stringBuffer.append(Self.XSLPATH)
        stringBuffer.append("configuration")
        stringBuffer.append(AbPathData_S.getInstance().SEPARATOR)
        Self.CONFIGURATIONPATH = stringBuffer.toString()
        stringBuffer.delete_(0, stringBuffer.length())
        stringBuffer.append(Self.CONFIGURATIONPATH)
        stringBuffer.append("user")
        stringBuffer.append(AbPathData_S.getInstance().SEPARATOR)
        Self.USERCONFIGURATIONPATH = stringBuffer.toString()
        stringBuffer.delete_(0, stringBuffer.length())
        stringBuffer.append(Self.CONFIGURATIONPATH)
        stringBuffer.append("context")
        stringBuffer.append(AbPathData_S.getInstance().SEPARATOR)
        Self.CONTEXTCONFIGURATIONPATH = stringBuffer.toString()
        stringBuffer.delete_(0, stringBuffer.length())
        Return Self
    End Method
End Type

Type FREEBLISKET_PATH_GLOBALS_S
    Global jinst:FREEBLISKET_PATH_GLOBALS_S
    Field instance:FREEBLISKET_PATH_GLOBALS

    Function jc:FREEBLISKET_PATH_GLOBALS_S()
        If jinst = Null Then
            jinst = New FREEBLISKET_PATH_GLOBALS_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New FREEBLISKET_PATH_GLOBALS.jinit_FREEBLISKET_PATH_GLOBALS()
    End Method
    

    Function getInstance:FREEBLISKET_PATH_GLOBALS()
        Return FREEBLISKET_PATH_GLOBALS_S.jc().instance
    End Function
End Type

