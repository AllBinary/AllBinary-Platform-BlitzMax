' Generated Code Do Not Modify
' package admin.taghelpers
' juses LogUtil AbeFactory LogConfigTypes LogConfigTypeFactory LicensingException Exception AbeClientInformationInterface HashMap HttpServletRequest CommonStrings PageContext

Type HelperFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HelperFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_HelperFactory:HelperFactory()
        Self.jfields_HelperFactory()
        Return Self
    End Method
End Type

Type HelperFactory_S
    Global jinst:HelperFactory_S

    Function jc:HelperFactory_S()
        If jinst = Null Then
            jinst = New HelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:Object(abeClientInformation:AbeClientInformationInterface, factoryName:String, className:String, hashMap_l:HashMap, httpServletRequest_l:HttpServletRequest)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Try
            Local params:Object[] = New Object[2]
            Local classes:String[] = New String[2]
            Local abeFactory_l:AbeFactory = AbeFactory_S.getInstance()
            classes[0] = JR.className(hashMap_l)
            classes[1] = abeFactory_l.getClass(abeClientInformation, "javax.servlet.http.HttpServletRequest")
            params[0] = hashMap_l
            params[1] = httpServletRequest_l
            Local anyType:Object = abeFactory_l.getInstance(abeClientInformation, className, classes, params)
            Return anyType
        Catch e:LicensingException
            Local error:String = (("Failed To Get Instance Args: HashMap=" + hashMap_l.toString()) + " HttpServletRequest=") + JR.str(httpServletRequest_l)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                logUtil_l.put(error, factoryName + "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", e)
            End If
            Throw e
        Catch e:Exception
            Local error:String = "Failed To Get Instance"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                logUtil_l.put(error, factoryName + "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", e)
            End If
            Return Null
        End Try
        Return Null
    End Function
    

    Function getInstance:Object(abeClientInformation:AbeClientInformationInterface, factoryName:String, className:String, hashMap_l:HashMap, pageContext_l:PageContext)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Try
            Local params:Object[] = New Object[2]
            Local classes:String[] = New String[2]
            Local abeFactory_l:AbeFactory = AbeFactory_S.getInstance()
            classes[0] = JR.className(hashMap_l)
            classes[1] = abeFactory_l.getClass(abeClientInformation, "javax.servlet.jsp.PageContext")
            params[0] = hashMap_l
            params[1] = pageContext_l
            Local anyType:Object = abeFactory_l.getInstance(abeClientInformation, className, classes, params)
            Return anyType
        Catch e:LicensingException
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Local error:String = (("Failed To Get Instance Args: HashMap=" + hashMap_l.toString()) + " PageContext=") + JR.str(pageContext_l)
                logUtil_l.put(error, factoryName + "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", e)
            End If
            Throw e
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                logUtil_l.put(commonStrings_l.EXCEPTION, factoryName + "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", e)
            End If
            Return Null
        End Try
        Return Null
    End Function
    

    Function getInstance:Object(abeClientInformation:AbeClientInformationInterface, factoryName:String, className:String, hashMap_l:HashMap, specialhashMap:HashMap, pageContext_l:PageContext)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Try
            Local params:Object[] = New Object[3]
            Local classes:String[] = New String[3]
            Local abeFactory_l:AbeFactory = AbeFactory_S.getInstance()
            classes[0] = JR.className(hashMap_l)
            classes[1] = JR.className(specialhashMap)
            classes[2] = abeFactory_l.getClass(abeClientInformation, "javax.servlet.jsp.PageContext")
            params[0] = hashMap_l
            params[1] = specialhashMap
            params[2] = pageContext_l
            Local anyType:Object = abeFactory_l.getInstance(abeClientInformation, className, classes, params)
            Return anyType
        Catch e:LicensingException
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Local error:String = (("Failed To Get Instance Args: HashMap=" + hashMap_l.toString()) + " PageContext=") + JR.str(pageContext_l)
                logUtil_l.put(error, factoryName + "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", e)
            End If
            Throw e
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                logUtil_l.put(commonStrings_l.EXCEPTION, factoryName + "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", e)
            End If
            Return Null
        End Try
        Return Null
    End Function
    

    Function getInstance:Object(abeClientInformation:AbeClientInformationInterface, factoryName:String, className:String)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Try
            Local anyType:Object = AbeFactory_S.getInstance().getInstance(abeClientInformation, className)
            Return anyType
        Catch e:LicensingException
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                logUtil_l.put(commonStrings_l.EXCEPTION, factoryName + "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", e)
            End If
            Throw e
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                logUtil_l.put(commonStrings_l.EXCEPTION, factoryName + "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", e)
            End If
            Return Null
        End Try
        Return Null
    End Function
End Type

