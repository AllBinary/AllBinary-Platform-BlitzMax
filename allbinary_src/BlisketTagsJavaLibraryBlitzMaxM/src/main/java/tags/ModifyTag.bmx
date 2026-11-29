' Generated Code Do Not Modify
' package tags
' juses HelperTag LogUtil LogConfigTypes LogConfigTypeFactory TagHelperFactoryInterface Method_ Exception LicensingException HttpServletRequest StringMaker CommonStrings AbResponseHandler JspTagException

Type ModifyTag Extends HelperTag
    ' logUtil is the field of HelperTag

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ModifyTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ModifyTag:ModifyTag(tagHelperFactoryInterface_l:TagHelperFactoryInterface)
        Self.jinit_HelperTag(tagHelperFactoryInterface_l)
        Self.jfields_ModifyTag()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method insert:String()
        Try
            Local helperClass:String = JR.className(Self.getHelper())
            Local method__l:Method_ = helperClass.getMethod("insert", Null)
            Local result:String = String(method__l.invoke(Self.getHelper(), Null))
            Return result
        Catch e:Exception
            Local error:String = "Failed to insert"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "insert()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method delete_:String()
        Try
            Local helperClass:String = JR.className(Self.getHelper())
            Local method__l:Method_ = helperClass.getMethod(Self.commonStrings_t.delete__u0, Null)
            Local result:String = String(method__l.invoke(Self.getHelper(), Null))
            Return result
        Catch e:Exception
            Local error:String = "Failed to delete"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "delete()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method update:String()
        Try
            Local helperClass:String = JR.className(Self.getHelper())
            Local method__l:Method_ = helperClass.getMethod("update", Null)
            Local result:String = String(method__l.invoke(Self.getHelper(), Null))
            Return result
        Catch e:Exception
            Local error:String = "Failed to update"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "update()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method doStartTag:Int()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                Local request:HttpServletRequest = HttpServletRequest(Self.pageContext.getRequest())
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Command: ")
                stringBuffer.append(Self.getCommand())
                stringBuffer.append(" Request URI: ")
                stringBuffer.append(request.getRequestURI())
                Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.tagStrings_t.DO_START_TAG)
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
            End If
            If Self.getCommand() <> Null Then
                Self.setHelper()
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                If Self.getCommand().compareTo(commonStrings_l.INSERT) = 0 Then
                    Local output:String = Self.insert()
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGEXTRAOUTPUT) Then
                        Self.pageContext.getOut().print(output + "<br />")
                    End If
                ElseIf Self.getCommand().compareTo(commonStrings_l.DELETE__u6) = 0 Then
                    Local output:String = Self.delete_()
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGEXTRAOUTPUT) Then
                        Self.pageContext.getOut().print(output + "<br />")
                    End If
                ElseIf Self.getCommand().compareTo(commonStrings_l.UPDATE) = 0 Then
                    Local output:String = Self.update()
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGEXTRAOUTPUT) Then
                        Self.pageContext.getOut().print(output + "<br />")
                    End If
                End If
            End If
            Return Self.EVAL_BODY_INCLUDE
        Catch e:LicensingException
            AbResponseHandler_S.sendJspTagLicensingRedirect(Self.pageContext, e)
            Return HelperTag_S.jc().SKIP_BODY
        Catch e:Exception
            AbResponseHandler_S.sendJspTagRedirect(Self.pageContext, e)
            Return HelperTag_S.jc().SKIP_BODY
        End Try
        Return 0
    End Method
End Type

Type ModifyTag_S
    Global jinst:ModifyTag_S

    Function jc:ModifyTag_S()
        If jinst = Null Then
            jinst = New ModifyTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

