' Generated Code Do Not Modify
' package org.allbinary.globals
' juses LogUtil CommonStrings AppUrlGlobals URLGLOBALS WebappClassLoaderInfo StringMaker StringValidationUtil CommonSeps ClassLoader

Type Globals Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Globals()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_Globals:Globals()
        Self.jfields_Globals()
        Return Self
    End Method
    

    Method init(classLoader_l:ClassLoader, pathString:String)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Local appUrlGlobals_l:AppUrlGlobals = New AppUrlGlobals.jinit_AppUrlGlobals()
        appUrlGlobals_l.setWebappPath(pathString)
        URLGLOBALS_S.init(appUrlGlobals_l)
        WebappClassLoaderInfo_S.setLoader(classLoader_l)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("Setting Up AllBinary System Configuration Args: ")
        stringBuffer.append(pathString)
        stringBuffer.append(" ClassLoader: ")
        stringBuffer.append(JR.className(classLoader_l))
        Self.logUtil_t.putF(stringBuffer.toString(), Self, commonStrings_l.INIT)
        Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
        If stringValidationUtil_l.isEmpty(pathString) Then
            stringBuffer.delete_(0, stringBuffer.length())
            stringBuffer.append("No Path Provided. Using Process Path: ")
            stringBuffer.append(pathString)
            stringBuffer.append(CommonSeps_S.getInstance().SPACE)
            stringBuffer.append(CommonSeps_S.getInstance().EQUALS)
            stringBuffer.append(CommonSeps_S.getInstance().SPACE)
            stringBuffer.append(URLGLOBALS_S.getWebappPath())
            Self.logUtil_t.putF(stringBuffer.toString(), Self, commonStrings_l.INIT)
        End If
        stringBuffer.delete_(0, stringBuffer.length())
        stringBuffer.append("Webapp Path Set To: ")
        stringBuffer.append(URLGLOBALS_S.getWebappPath())
        Self.logUtil_t.putF(stringBuffer.toString(), Self, commonStrings_l.INIT)
    End Method
End Type

Type Globals_S
    Global jinst:Globals_S
    Field instance:Globals

    Function jc:Globals_S()
        If jinst = Null Then
            jinst = New Globals_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New Globals.jinit_Globals()
    End Method
    

    Function getInstance:Globals()
        Return Globals_S.jc().instance
    End Function
End Type

