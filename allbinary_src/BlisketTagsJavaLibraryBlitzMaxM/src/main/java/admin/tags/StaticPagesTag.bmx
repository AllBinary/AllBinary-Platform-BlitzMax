' Generated Code Do Not Modify
' package admin.tags
' juses TableTag LogUtil StaticPagesHelperFactory StaticPagesRequestHelperFactory Method_ LicensingException LogConfigTypes LogConfigTypeFactory Exception SearchData TransformInfoData AbResponseHandler JspTagException

Type StaticPagesTag Extends TableTag
    ' logUtil is the field of TableTag
    Field xslFile_StaticPagesTag:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StaticPagesTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_StaticPagesTag:StaticPagesTag()
        Self.jinit_TableTag()
        Self.jfields_StaticPagesTag()
        Self.setTagHelperFactory(New StaticPagesHelperFactory.jinit_StaticPagesHelperFactory())
        Self.setTagRequestHelperFactory(New StaticPagesRequestHelperFactory.jinit_StaticPagesRequestHelperFactory())
        Return Self
    End Method
    

    Method setXsl(value:String)
        Self.xslFile_StaticPagesTag = value
    End Method
    

    Method generateStaticPages:String()
        Try
            Local anyType:Object = New StaticPagesRequestHelperFactory.jinit_StaticPagesRequestHelperFactory().getInstance(Self.getPropertiesHashMap(), Self.pageContext)
            Local helperClass:String = JR.className(anyType)
            Local method__l:Method_ = helperClass.getMethod("generateStaticPages", Null)
            Local result:String = String(method__l.invoke(anyType, Null))
            Return result
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            Local error:String = "Failed to generate staticpages table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "generateStaticPages()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method makePublic:String()
        Try
            Local anyType:Object = New StaticPagesRequestHelperFactory.jinit_StaticPagesRequestHelperFactory().getInstance(Self.getPropertiesHashMap(), Self.pageContext)
            Local helperClass:String = JR.className(anyType)
            Local method__l:Method_ = helperClass.getMethod("makePublic", Null)
            Local result:String = String(method__l.invoke(anyType, Null))
            Return result
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            Local error:String = "Failed to makePublic"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "makePublic()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method doStartTag:Int()
        Try
            If Self.isEnabled() Then
                If Self.getCommand() <> Null Then
                    If Self.getCommand().compareTo(SearchData_S.jc().GENERATESTATICPAGES) = 0 Then
                        Self.getPropertiesHashMap().put(TransformInfoData_S.getInstance().TEMPLATEFILENAME, Self.xslFile_StaticPagesTag)
                        Local output:String = Self.generateStaticPages()
                        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGEXTRAOUTPUT) Then
                            Self.pageContext.getOut().print(output)
                        End If
                    ElseIf Self.getCommand().compareTo(SearchData_S.jc().MAKEPUBLIC) = 0 Then
                        Local output:String = Self.makePublic()
                        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGEXTRAOUTPUT) Then
                            Self.pageContext.getOut().print(output)
                        End If
                    Else
                        Return Super.doStartTag()
                    End If
                End If
            End If
            Return TableTag_S.jc().SKIP_BODY
        Catch e:LicensingException
            AbResponseHandler_S.sendJspTagLicensingRedirect(Self.pageContext, e)
            Return TableTag_S.jc().SKIP_BODY
        Catch e:Exception
            AbResponseHandler_S.sendJspTagRedirect(Self.pageContext, e)
            Return TableTag_S.jc().SKIP_BODY
        End Try
        Return 0
    End Method
End Type

Type StaticPagesTag_S
    Global jinst:StaticPagesTag_S

    Function jc:StaticPagesTag_S()
        If jinst = Null Then
            jinst = New StaticPagesTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

