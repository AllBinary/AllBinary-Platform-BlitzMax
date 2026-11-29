' Generated Code Do Not Modify
' package admin.tags
' juses PropertiesTag LogUtil TagHelperFactoryInterface JInteger LogConfigTypes LogConfigTypeFactory StringValidationUtil BooleanUtil Exception Method_ LicensingException HttpServletRequest StringMaker SqlStrings GLOBALS2 AbResponseHandler JspTagException

Type TableTag Extends PropertiesTag
    ' logUtil is the field of PropertiesTag
    Field enabled_TableTag:String
    Field tagHelperFactoryInterface_TableTag_t:TagHelperFactoryInterface
    Field tagRequestHelperFactoryInterface_TableTag:TagHelperFactoryInterface
    Field requestObject_TableTag:Object
    Field current_TableTag:JInteger
    Field total_TableTag:JInteger

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TableTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TableTag:TableTag()
        Self.jinit_PropertiesTag()
        Self.jfields_TableTag()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method setIsSelected(enabled:String)
        Self.enabled_TableTag = enabled
    End Method
    

    Method isEnabled:Int()
        If (Not StringValidationUtil_S.getInstance().isEmpty(Self.enabled_TableTag)) Then
            If BooleanUtil_S.getInstance().getFromString(Self.enabled_TableTag) Or ((Self.enabled_TableTag).Compare("on") = 0) Then
                Return True
            End If
        End If
        Return False
    End Method
    

    Method setTagHelperFactory(tagHelperFactoryInterface_l:TagHelperFactoryInterface)
        Self.tagHelperFactoryInterface_TableTag_t = tagHelperFactoryInterface_l
    End Method
    

    Method getTagHelperFactoryInterface:TagHelperFactoryInterface()
        Return Self.tagHelperFactoryInterface_TableTag_t
    End Method
    

    Method setTagRequestHelperFactory(tagHelperFactoryInterface_l:TagHelperFactoryInterface)
        Self.tagRequestHelperFactoryInterface_TableTag = tagHelperFactoryInterface_l
    End Method
    

    Method getTagRequestHelperFactoryInterface:TagHelperFactoryInterface()
        Return Self.tagRequestHelperFactoryInterface_TableTag
    End Method
    

    Method setCurrent(current:JInteger)
        Self.current_TableTag = current
    End Method
    

    Method getCurrent:JInteger()
        Return Self.current_TableTag
    End Method
    

    Method setTotal(total:JInteger)
        Self.total_TableTag = total
    End Method
    

    Method getTotal:JInteger()
        Return Self.total_TableTag
    End Method
    

    Method drop:String()
        Try
            Local anyType:Object = Self.getTagHelperFactoryInterface().getInstance(Self.getPropertiesHashMap(), Self.pageContext)
            Local addressHelperClass:String = JR.className(anyType)
            Local method__l:Method_ = addressHelperClass.getMethod("drop", Null)
            Local result:String = String(method__l.invoke(anyType, Null))
            Return result
        Catch e:Exception
            Local error:String = "Failed to drop table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.DROP, e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method create:String()
        Try
            Local anyType:Object = Self.getTagHelperFactoryInterface().getInstance(Self.getPropertiesHashMap(), Self.pageContext)
            Local addressHelperClass:String = JR.className(anyType)
            Local method__l:Method_ = addressHelperClass.getMethod("create", Null)
            Local result:String = String(method__l.invoke(anyType, Null))
            Return result
        Catch e:Exception
            Local error:String = "Failed to create table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "create()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method restore:String()
        Try
            Local anyType:Object = Self.getTagHelperFactoryInterface().getInstance(Self.getPropertiesHashMap(), Self.pageContext)
            Local addressHelperClass:String = JR.className(anyType)
            Local method__l:Method_ = addressHelperClass.getMethod("restore", Null)
            Local result:String = String(method__l.invoke(anyType, Null))
            Return result
        Catch e:Exception
            Local error:String = "Failed to restore backup"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "restore()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method backup:String()
        Try
            Local anyType:Object = Self.getTagHelperFactoryInterface().getInstance(Self.getPropertiesHashMap(), Self.pageContext)
            Local addressHelperClass:String = JR.className(anyType)
            Local method__l:Method_ = addressHelperClass.getMethod("backup", Null)
            Local result:String = String(method__l.invoke(anyType, Null))
            Return result
        Catch e:Exception
            Local error:String = "Failed to make backup"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "backup()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method insert:String()
        Try
            Local helperClass:String = JR.className(Self.requestObject_TableTag)
            Local method__l:Method_ = helperClass.getMethod("insert", Null)
            Local result:String = String(method__l.invoke(Self.requestObject_TableTag, Null))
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
            Local helperClass:String = JR.className(Self.requestObject_TableTag)
            Local method__l:Method_ = helperClass.getMethod(Self.commonStrings_t.delete_, Null)
            Local result:String = String(method__l.invoke(Self.requestObject_TableTag, Null))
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
            Local helperClass:String = JR.className(Self.requestObject_TableTag)
            Local method__l:Method_ = helperClass.getMethod("update", Null)
            Local result:String = String(method__l.invoke(Self.requestObject_TableTag, Null))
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
                stringBuffer.append("TableTag Helper: ")
                stringBuffer.append(JR.className(Self.getTagHelperFactoryInterface()))
                stringBuffer.append(" Request URI: ")
                stringBuffer.append(request.getRequestURI())
                Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.tagStrings_t.DO_START_TAG)
            End If
            If Self.getTagRequestHelperFactoryInterface() <> Null Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                    Self.logUtil_t.putF("TableTag RequestHelper: " + JR.className(Self.getTagRequestHelperFactoryInterface()), Self, Self.tagStrings_t.DO_START_TAG)
                End If
            Else
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                    Self.logUtil_t.putF("TableTag RequestHelper: null", Self, Self.tagStrings_t.DO_START_TAG)
                End If
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                Self.logUtil_t.putF("TableTag this.getCommand(): " + JR.str(Self.getCommand()), Self, Self.tagStrings_t.DO_START_TAG)
            End If
            If Self.isEnabled() Then
                If Self.getCommand() <> Null Then
                    If ((((Self.getCommand().compareTo(Self.commonStrings_t.INSERT) = 0) Or (Self.getCommand().compareTo(SqlStrings_S.getInstance().INSERT_INTO) = 0)) Or (Self.getCommand().compareTo(Self.commonStrings_t.DELETE_) = 0)) Or (Self.getCommand().compareTo(Self.commonStrings_t.UPDATE) = 0)) Or (Self.getCommand().compareTo(SqlStrings_S.getInstance().UPDATE) = 0) Then
                        Self.requestObject_TableTag = Self.getTagRequestHelperFactoryInterface().getInstance(Self.getPropertiesHashMap(), Self.pageContext)
                    End If
                    If (Self.getCommand().compareTo(Self.commonStrings_t.INSERT) = 0) Or (Self.getCommand().compareTo(SqlStrings_S.getInstance().INSERT_INTO) = 0) Then
                        Self.insert()
                    ElseIf Self.getCommand().compareTo(Self.commonStrings_t.DELETE_) = 0 Then
                        Self.delete_()
                    ElseIf (Self.getCommand().compareTo(Self.commonStrings_t.UPDATE) = 0) Or (Self.getCommand().compareTo(SqlStrings_S.getInstance().UPDATE) = 0) Then
                        Self.update()
                    End If
                    If Self.getCommand().compareTo(GLOBALS2_S.jc().BACKUP) = 0 Then
                        Local output:String = Self.backup()
                        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGEXTRAOUTPUT) Then
                            Self.pageContext.getOut().print(output + "<br />")
                        End If
                        Return PropertiesTag_S.jc().SKIP_BODY
                    ElseIf Self.getCommand().compareTo(GLOBALS2_S.jc().RESTORE) = 0 Then
                        Self.getPropertiesHashMap().put("current", Self.getCurrent())
                        Self.getPropertiesHashMap().put("total", Self.getTotal())
                        Local output:String = Self.restore()
                        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGEXTRAOUTPUT) Then
                            Self.pageContext.getOut().print(output + "<br />")
                        End If
                        Return PropertiesTag_S.jc().SKIP_BODY
                    ElseIf Self.getCommand().compareTo(Self.commonStrings_t.DROP) = 0 Then
                        Local output:String = Self.drop()
                        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGEXTRAOUTPUT) Then
                            Self.pageContext.getOut().print(output + "<br />")
                        End If
                        Return PropertiesTag_S.jc().SKIP_BODY
                    ElseIf Self.getCommand().compareTo(Self.commonStrings_t.CREATE) = 0 Then
                        Local output:String = Self.create()
                        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGEXTRAOUTPUT) Then
                            Self.pageContext.getOut().print(output + "<br />")
                        End If
                        Return PropertiesTag_S.jc().SKIP_BODY
                    ElseIf Self.getCommand().compareTo(Self.commonStrings_t.INSERT) = 0 Then
                        Local output:String = Self.insert()
                        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGEXTRAOUTPUT) Then
                            Self.pageContext.getOut().print(output + "<br />")
                        End If
                    ElseIf Self.getCommand().compareTo(Self.commonStrings_t.DELETE_) = 0 Then
                        Local output:String = Self.delete_()
                        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGEXTRAOUTPUT) Then
                            Self.pageContext.getOut().print(output + "<br />")
                        End If
                    ElseIf Self.getCommand().compareTo(Self.commonStrings_t.UPDATE) = 0 Then
                        Local output:String = Self.update()
                        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGEXTRAOUTPUT) Then
                            Self.pageContext.getOut().print(output + "<br />")
                        End If
                    End If
                End If
            End If
            Return PropertiesTag_S.jc().EVAL_BODY_INCLUDE
        Catch e:LicensingException
            AbResponseHandler_S.sendJspTagLicensingRedirect(Self.pageContext, e)
            Return PropertiesTag_S.jc().SKIP_BODY
        Catch e:Exception
            AbResponseHandler_S.sendJspTagRedirect(Self.pageContext, e)
            Return PropertiesTag_S.jc().SKIP_BODY
        End Try
        Return 0
    End Method
End Type

Type TableTag_S
    Global jinst:TableTag_S

    Function jc:TableTag_S()
        If jinst = Null Then
            jinst = New TableTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

