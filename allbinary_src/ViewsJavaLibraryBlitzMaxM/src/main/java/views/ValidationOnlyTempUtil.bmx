' Generated Code Do Not Modify
' package views
' juses LogUtil CommonStrings LogConfigTypes LogConfigTypeFactory StringUtil Exception ValidationComponentInterface

Type ValidationOnlyTempUtil Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ValidationOnlyTempUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ValidationOnlyTempUtil:ValidationOnlyTempUtil()
        Self.jfields_ValidationOnlyTempUtil()
        Return Self
    End Method
    

    Method view:String(validationComponentInterface_l:ValidationComponentInterface)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("View Name: " + validationComponentInterface_l.getTransformInfoInterface().getName(), Self, "view()")
            End If
            Return StringUtil_S.getInstance().EMPTY_STRING
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, "view()", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
End Type

Type ValidationOnlyTempUtil_S
    Global jinst:ValidationOnlyTempUtil_S
    Field instance:ValidationOnlyTempUtil

    Function jc:ValidationOnlyTempUtil_S()
        If jinst = Null Then
            jinst = New ValidationOnlyTempUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ValidationOnlyTempUtil.jinit_ValidationOnlyTempUtil()
    End Method
    

    Function getInstance:ValidationOnlyTempUtil()
        Return ValidationOnlyTempUtil_S.jc().instance
    End Function
End Type

