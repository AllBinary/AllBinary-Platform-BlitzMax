' Generated Code Do Not Modify
' package admin.taghelpers
' juses LogUtil CommonStrings HashMap PageContext URLGLOBALS Exception AppUrlGlobals LogConfigTypes LogConfigTypeFactory

Type CustomLoaderHelper Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CustomLoaderHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_CustomLoaderHelper:CustomLoaderHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jfields_CustomLoaderHelper()
        Return Self
    End Method
    

    Method jinit_CustomLoaderHelper:CustomLoaderHelper()
        Self.jfields_CustomLoaderHelper()
        Return Self
    End Method
    

    Method getWebappPath:String()
        Try
            Return URLGLOBALS_S.getWebappPath()
        Catch e:Exception
            Return ""
        End Try
        Return ""
    End Method
    

    Method setWebappPath(path:String)
        Try
            Local urlGlobals_l:AppUrlGlobals = New AppUrlGlobals.jinit_AppUrlGlobals()
            urlGlobals_l.setWebappPath(path)
            URLGLOBALS_S.init(urlGlobals_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "setWebappPath()", e)
            End If
        End Try
    End Method
End Type

Type CustomLoaderHelper_S
    Global jinst:CustomLoaderHelper_S

    Function jc:CustomLoaderHelper_S()
        If jinst = Null Then
            jinst = New CustomLoaderHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

