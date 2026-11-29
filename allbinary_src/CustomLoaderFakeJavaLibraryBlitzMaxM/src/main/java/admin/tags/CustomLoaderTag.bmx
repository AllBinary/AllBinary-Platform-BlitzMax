' Generated Code Do Not Modify
' package admin.tags
' juses CustomTagSupport LogUtil AppUrlGlobals URLGLOBALS LogConfigTypes LogConfigTypeFactory Exception LicensingException GLOBALS2 AbResponseHandler JspTagException

Type CustomLoaderTag Extends CustomTagSupport
    Field logUtil_t:LogUtil
    Field command_CustomLoaderTag:String
    Field webappPath_CustomLoaderTag:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CustomLoaderTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_CustomLoaderTag:CustomLoaderTag()
        Self.jinit_CustomTagSupport()
        Self.jfields_CustomLoaderTag()
        Return Self
    End Method
    

    Method setCommand(command:String)
        Self.command_CustomLoaderTag = command
    End Method
    

    Method setWebappPath(value:String)
        Self.webappPath_CustomLoaderTag = value
    End Method
    

    Method setCustomLoaderWebappPath()
        Try
            Local urlGlobals_l:AppUrlGlobals = New AppUrlGlobals.jinit_AppUrlGlobals()
            urlGlobals_l.setWebappPath(Self.webappPath_CustomLoaderTag)
            URLGLOBALS_S.init(urlGlobals_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "setCustomLoaderWebappPath()", e)
            End If
        End Try
    End Method
    

    Method doStartTag:Int()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.tagStrings_t.DO_START_TAG)
            End If
            If Self.command_CustomLoaderTag <> Null Then
                If (Self.command_CustomLoaderTag).Compare(GLOBALS2_S.jc().SET) = 0 Then
                    Self.setCustomLoaderWebappPath()
                End If
            End If
            Return CustomTagSupport_S.jc().SKIP_BODY
        Catch e:LicensingException
            AbResponseHandler_S.sendJspTagLicensingRedirect(Self.pageContext, e)
            Return CustomTagSupport_S.jc().SKIP_BODY
        Catch e:Exception
            AbResponseHandler_S.sendJspTagRedirect(Self.pageContext, e)
            Return CustomTagSupport_S.jc().SKIP_BODY
        End Try
        Return 0
    End Method
End Type

Type CustomLoaderTag_S
    Global jinst:CustomLoaderTag_S

    Function jc:CustomLoaderTag_S()
        If jinst = Null Then
            jinst = New CustomLoaderTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

