' Generated Code Do Not Modify
' package admin.tags
' juses TableTag LogUtil CategoryHelperFactory CategoryRequestHelperFactory Method_ LicensingException LogConfigTypes LogConfigTypeFactory Exception TransformInfoData CategoryData AbResponseHandler JspTagException

Type CategoryTag Extends TableTag
    ' logUtil is the field of TableTag
    Field xsl_CategoryTag:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CategoryTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_CategoryTag:CategoryTag()
        Self.jinit_TableTag()
        Self.jfields_CategoryTag()
        Self.setTagHelperFactory(New CategoryHelperFactory.jinit_CategoryHelperFactory())
        Self.setTagRequestHelperFactory(New CategoryRequestHelperFactory.jinit_CategoryRequestHelperFactory())
        Return Self
    End Method
    

    Method setXsl(value:String)
        Self.xsl_CategoryTag = value
    End Method
    

    Method viewCategory:String()
        Try
            Local anyType:Object = New CategoryRequestHelperFactory.jinit_CategoryRequestHelperFactory().getInstance(Self.getPropertiesHashMap(), Self.pageContext)
            Local helperClass:String = JR.className(anyType)
            Local method__l:Method_ = helperClass.getMethod("viewCategory", Null)
            Local result:String = String(method__l.invoke(anyType, Null))
            Return result
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            Local error:String = "Failed to view a Category"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "viewCategory()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method viewCategories:String()
        Try
            Local anyType:Object = New CategoryRequestHelperFactory.jinit_CategoryRequestHelperFactory().getInstance(Self.getPropertiesHashMap(), Self.pageContext)
            Local helperClass:String = JR.className(anyType)
            Local method__l:Method_ = helperClass.getMethod("viewCategories", Null)
            Local result:String = String(method__l.invoke(anyType, Null))
            Return result
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            Local error:String = "Failed to view a Categories"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "viewCategories()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method doStartTag:Int()
        Try
            If Self.isEnabled() Then
                If Self.getCommand() <> Null Then
                    Self.getPropertiesHashMap().put(TransformInfoData_S.getInstance().TEMPLATEFILENAME, Self.xsl_CategoryTag)
                    If Self.getCommand().compareTo(CategoryData_S.getInstance().VIEW) = 0 Then
                        Local output:String = Self.viewCategory()
                        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGEXTRAOUTPUT) Then
                            Self.pageContext.getOut().print(output)
                        End If
                    ElseIf Self.getCommand().compareTo(CategoryData_S.getInstance().VIEW) = 0 Then
                        Local output:String = Self.viewCategories()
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

Type CategoryTag_S
    Global jinst:CategoryTag_S

    Function jc:CategoryTag_S()
        If jinst = Null Then
            jinst = New CategoryTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

