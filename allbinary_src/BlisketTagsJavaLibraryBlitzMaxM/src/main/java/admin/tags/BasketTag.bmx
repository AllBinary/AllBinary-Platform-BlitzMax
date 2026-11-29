' Generated Code Do Not Modify
' package admin.tags
' juses CustomTagSupport LogUtil HashMap BasketHelperFactory Method_ JBoolean LicensingException LogConfigTypes LogConfigTypeFactory Exception BasketRequestHelperFactory StdUtil StoreFrontData BasketData AbResponseHandler JspTagException

Type BasketTag Extends CustomTagSupport
    Field logUtil_t:LogUtil
    Field command_BasketTag:String
    Field storeName_BasketTag:String
    Field propertiesHashMap_BasketTag:HashMap

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasketTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_BasketTag:BasketTag()
        Self.jinit_CustomTagSupport()
        Self.jfields_BasketTag()
        Return Self
    End Method
    

    Method setCommand(command:String)
        Self.command_BasketTag = command
    End Method
    

    Method setStoreName(value:String)
        Self.storeName_BasketTag = value
    End Method
    

    Method isBasketEmpty:Int()
        Try
            Local anyType:Object = New BasketHelperFactory.jinit_BasketHelperFactory().getInstance(Self.propertiesHashMap_BasketTag, Self.pageContext)
            Local method__l:Method_ = JR.className(anyType).getMethod("isBasketEmpty", Null)
            Local emptyBoolean:JBoolean = JBoolean(method__l.invoke(anyType, Null))
            Return emptyBoolean.booleanValue()
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "isBasketEmpty()", e)
            End If
            Return True
        End Try
        Return False
    End Method
    

    Method addItemToBasket:Int()
        Try
            Local anyType:Object = New BasketRequestHelperFactory.jinit_BasketRequestHelperFactory().getInstance(Self.propertiesHashMap_BasketTag, Self.pageContext)
            Local method__l:Method_ = JR.className(anyType).getMethod("addItemToBasket", Null)
            Local emptyBoolean:JBoolean = JBoolean(method__l.invoke(anyType, Null))
            Return emptyBoolean.booleanValue()
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            Local error:String = "Failed to add item from Basket"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "addItemToBasket()", e)
            End If
            Return False
        End Try
        Return False
    End Method
    

    Method removeItemFromBasket:Int()
        Try
            Local anyType:Object = New BasketRequestHelperFactory.jinit_BasketRequestHelperFactory().getInstance(Self.propertiesHashMap_BasketTag, Self.pageContext)
            Local method__l:Method_ = JR.className(anyType).getMethod("removeItemFromBasket", Null)
            Local emptyBoolean:JBoolean = JBoolean(method__l.invoke(anyType, Null))
            Return emptyBoolean.booleanValue()
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            Local error:String = "Failed to remove item from Basket"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "removeItemFromBasket()", e)
            End If
            Return False
        End Try
        Return False
    End Method
    

    Method adjustBasket:Int()
        Try
            Local anyType:Object = New BasketRequestHelperFactory.jinit_BasketRequestHelperFactory().getInstance(Self.propertiesHashMap_BasketTag, Self.pageContext)
            Local method__l:Method_ = JR.className(anyType).getMethod("adjustBasket", Null)
            Local emptyBoolean:JBoolean = JBoolean(method__l.invoke(anyType, Null))
            Return emptyBoolean.booleanValue()
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            Local error:String = "Failed to Adjust Basket"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "adjustBasket()", e)
            End If
            Return False
        End Try
        Return False
    End Method
    

    Method doStartTag:Int()
        Try
            If Self.command_BasketTag <> Null Then
                Self.propertiesHashMap_BasketTag = StdUtil_S.getInstance().createHashMap()
                Self.propertiesHashMap_BasketTag.put(StoreFrontData_S.getInstance().NAME, Self.storeName_BasketTag)
                If (Self.command_BasketTag).Compare(BasketData_S.jc().INSERT) = 0 Then
                    If (Not Self.addItemToBasket()) Then
                        Self.pageContext.getOut().println("Item is not currently being sold.<p/>")
                    End If
                ElseIf (Self.command_BasketTag).Compare(BasketData_S.jc().DELETE_) = 0 Then
                    Self.removeItemFromBasket()
                ElseIf (Self.command_BasketTag).Compare(BasketData_S.jc().ADJUST) = 0 Then
                    Self.adjustBasket()
                ElseIf (Self.command_BasketTag).Compare(BasketData_S.jc().ISEMPTY) = 0 Then
                    If Self.isBasketEmpty() Then
                        Return Self.EVAL_BODY_INCLUDE
                    Else
                        Return CustomTagSupport_S.jc().SKIP_BODY
                    End If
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

Type BasketTag_S
    Global jinst:BasketTag_S

    Function jc:BasketTag_S()
        If jinst = Null Then
            jinst = New BasketTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

