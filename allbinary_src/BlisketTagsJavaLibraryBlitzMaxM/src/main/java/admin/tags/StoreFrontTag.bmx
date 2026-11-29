' Generated Code Do Not Modify
' package admin.tags
' juses CustomTagSupport LogUtil HashMap StoreFrontHelperFactory Method_ LicensingException LogConfigTypes LogConfigTypeFactory Exception StdUtil StoreFrontData GLOBALS2 AbResponseHandler JspTagException

Type StoreFrontTag Extends CustomTagSupport
    Field logUtil_t:LogUtil
    Field command_StoreFrontTag:String
    Field storeName_StoreFrontTag:String
    Field propertiesHashMap_StoreFrontTag:HashMap

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreFrontTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_StoreFrontTag:StoreFrontTag()
        Self.jinit_CustomTagSupport()
        Self.jfields_StoreFrontTag()
        Return Self
    End Method
    

    Method setCommand(command:String)
        Self.command_StoreFrontTag = command
    End Method
    

    Method setStoreName(value:String)
        Self.storeName_StoreFrontTag = value
    End Method
    

    Method getCurrentLocation:String()
        Try
            Local anyType:Object = New StoreFrontHelperFactory.jinit_StoreFrontHelperFactory().getInstance(Self.propertiesHashMap_StoreFrontTag, Self.pageContext)
            Local method__l:Method_ = JR.className(anyType).getMethod("getCurrentLocation", Null)
            Local result:String = String(method__l.invoke(anyType, Null))
            Return result
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            Local error:String = "Failed to retrieve current location"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "getCurrentLocation()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method getCurrentHomeLocation:String()
        Try
            Local anyType:Object = New StoreFrontHelperFactory.jinit_StoreFrontHelperFactory().getInstance(Self.propertiesHashMap_StoreFrontTag, Self.pageContext)
            Local method__l:Method_ = JR.className(anyType).getMethod("getCurrentHomeLocation", Null)
            Local result:String = String(method__l.invoke(anyType, Null))
            Return result
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            Local error:String = "Failed to retrieve current home location"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "getCurrentHomeLocation()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method doStartTag:Int()
        Try
            If Self.command_StoreFrontTag <> Null Then
                Self.propertiesHashMap_StoreFrontTag = StdUtil_S.getInstance().createHashMap()
                Self.propertiesHashMap_StoreFrontTag.put(StoreFrontData_S.getInstance().NAME, Self.storeName_StoreFrontTag)
                If (Self.command_StoreFrontTag).Compare(GLOBALS2_S.jc().GETCURRENTLOCATION) = 0 Then
                    Self.pageContext.getOut().print(Self.getCurrentLocation())
                ElseIf (Self.command_StoreFrontTag).Compare(GLOBALS2_S.jc().GETCURRENTHOMELOCATION) = 0 Then
                    Self.pageContext.getOut().print(Self.getCurrentHomeLocation())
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

Type StoreFrontTag_S
    Global jinst:StoreFrontTag_S

    Function jc:StoreFrontTag_S()
        If jinst = Null Then
            jinst = New StoreFrontTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

