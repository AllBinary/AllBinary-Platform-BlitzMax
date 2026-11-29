' Generated Code Do Not Modify
' package tags.generic.inventory
' juses StoreValidationTransformTag LogUtil InventoryHelperFactory Method_ LicensingException LogConfigTypes LogConfigTypeFactory Exception GLOBALS2 AbResponseHandler JspTagException

Type InventoryTag Extends StoreValidationTransformTag
    ' logUtil is the field of StoreValidationTransformTag

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InventoryTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_InventoryTag:InventoryTag()
        Self.jinit_StoreValidationTransformTag()
        Self.jfields_InventoryTag()
        Return Self
    End Method
    

    Method search()
        Try
            Local anyType:Object = New InventoryHelperFactory.jinit_InventoryHelperFactory().getInstance(Self.getPropertiesHashMap(), Self.pageContext)
            Local addressHelperClass:String = JR.className(anyType)
            Local method__l:Method_ = addressHelperClass.getMethod("search", Null)
            Local result:String = String(method__l.invoke(anyType, Null))
            Self.pageContext.getOut().print(result)
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            Local error:String = "Failed to search Inventory by keyword"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "search()", e)
            End If
            Try
                Self.pageContext.getOut().print(error + "<br>")
                Self.pageContext.getOut().print(("Exception: " + JR.str(e)) + "<br>")
            Catch e2:Exception
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().LICENSINGERROR) Then
                    Self.logUtil_t.put("Exception in Exception Handling", Self, "search()", e)
                End If
            End Try
        End Try
    End Method
    

    Method viewSummary()
        Try
            Local anyType:Object = New InventoryHelperFactory.jinit_InventoryHelperFactory().getInstance(Self.getPropertiesHashMap(), Self.pageContext)
            Local helperClass:String = JR.className(anyType)
            Local method__l:Method_ = helperClass.getMethod("viewSummary", Null)
            Local result:String = String(method__l.invoke(anyType, Null))
            Self.pageContext.getOut().print(result)
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            Local error:String = "Failed to View Summary"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "viewSummary()", e)
            End If
            Try
                Self.pageContext.getOut().print(error + "<br>")
                Self.pageContext.getOut().print(("Exception: " + JR.str(e)) + "<br>")
            Catch e2:Exception
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().LICENSINGERROR) Then
                    Self.logUtil_t.put("Exception in Exception Handling", Self, "viewSummary())", e)
                End If
            End Try
        End Try
    End Method
    

    Method doStartTag:Int()
        Try
            If Self.getCommand() <> Null Then
                If Self.getCommand().compareTo(GLOBALS2_S.jc().SEARCH) = 0 Then
                    Self.setName("Basic Search Inventory View")
                    Self.setObjectFile("views.generic.inventory.AutoSearchValidationInventoryView")
                    Self.search()
                    Return StoreValidationTransformTag_S.jc().EVAL_BODY_INCLUDE
                ElseIf Self.getCommand().compareTo(GLOBALS2_S.jc().VIEWSUMMARY) = 0 Then
                    Self.setName("Basic Inventory View")
                    Self.setObjectFile("views.generic.inventory.AutoValidationInventoryView")
                    Self.viewSummary()
                    Return StoreValidationTransformTag_S.jc().EVAL_BODY_INCLUDE
                ElseIf Self.getCommand().compareTo(GLOBALS2_S.jc().VIEW) = 0 Then
                    Self.setName("Basic Inventory View")
                    Self.setObjectFile("views.generic.inventory.AutoValidationInventoryView")
                    Return Super.doStartTag()
                Else
                    Throw New Exception.jinit_Exception("No Such View Command: " + JR.str(Self.getCommand()))
                End If
            End If
            Throw New Exception.jinit_Exception("Command Null")
        Catch e:LicensingException
            AbResponseHandler_S.sendJspTagLicensingRedirect(Self.pageContext, e)
            Return StoreValidationTransformTag_S.jc().SKIP_BODY
        Catch e:Exception
            AbResponseHandler_S.sendJspTagRedirect(Self.pageContext, e)
            Return StoreValidationTransformTag_S.jc().SKIP_BODY
        End Try
        Return 0
    End Method
End Type

Type InventoryTag_S
    Global jinst:InventoryTag_S

    Function jc:InventoryTag_S()
        If jinst = Null Then
            jinst = New InventoryTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

