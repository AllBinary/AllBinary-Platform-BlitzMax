' Generated Code Do Not Modify
' package views.admin.orderhistory
' juses HttpStoreComponentView ValidationComponentInterface DomNodeInterface LogUtil HttpServletRequest TransformInfoInterface Exception OrderHistoryData GLOBALS2 LogConfigTypes LogConfigTypeFactory StringMaker OrderData Node OrderHistoryEntityFactory BasicArrayList OrderHistory ModDomHelper Document JBoolean Calendar TimeUtil JLong StringUtil StringValidationUtil

Type DateRangeOrderHistoryView Extends HttpStoreComponentView Implements ValidationComponentInterface, DomNodeInterface
    ' logUtil is the field of HttpStoreComponentView
    Field VIEWALLORDERS_DateRangeOrderHistoryView:String
    Field VIEWORDERSINLASTHOUR_DateRangeOrderHistoryView:String
    Field VIEWORDERSINLASTDAY_DateRangeOrderHistoryView:String
    Field VIEWORDERSINLASTWEEK_DateRangeOrderHistoryView:String
    Field VIEWORDERSINLAST30DAYS_DateRangeOrderHistoryView:String
    Field request_DateRangeOrderHistoryView:HttpServletRequest
    Field shipped_DateRangeOrderHistoryView:String
    Field partiallyShipped_DateRangeOrderHistoryView:String
    Field processing_DateRangeOrderHistoryView:String
    Field preprocessing_DateRangeOrderHistoryView:String
    Field cancelled_DateRangeOrderHistoryView:String
    Field dateType_DateRangeOrderHistoryView:String
    Field toDate_DateRangeOrderHistoryView:String
    Field fromDate_DateRangeOrderHistoryView:String
    Field fromYear_DateRangeOrderHistoryView:String
    Field fromMonth_DateRangeOrderHistoryView:String
    Field fromDay_DateRangeOrderHistoryView:String
    Field fromHour_DateRangeOrderHistoryView:String
    Field toYear_DateRangeOrderHistoryView:String
    Field toMonth_DateRangeOrderHistoryView:String
    Field toDay_DateRangeOrderHistoryView:String
    Field toHour_DateRangeOrderHistoryView:String
    Field command_DateRangeOrderHistoryView:String
    Field ON_DateRangeOrderHistoryView:String
    Field MAXLEN_DateRangeOrderHistoryView:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DateRangeOrderHistoryView()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.VIEWALLORDERS_DateRangeOrderHistoryView = "View All"
        Self.VIEWORDERSINLASTHOUR_DateRangeOrderHistoryView = "Last Hour"
        Self.VIEWORDERSINLASTDAY_DateRangeOrderHistoryView = "Last Day"
        Self.VIEWORDERSINLASTWEEK_DateRangeOrderHistoryView = "Last Week"
        Self.VIEWORDERSINLAST30DAYS_DateRangeOrderHistoryView = "30 Days"
        Self.ON_DateRangeOrderHistoryView = "on"
        Self.MAXLEN_DateRangeOrderHistoryView = 15
    End Method
    

    Method jinit_DateRangeOrderHistoryView:DateRangeOrderHistoryView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_DateRangeOrderHistoryView()
        Self.request_DateRangeOrderHistoryView = HttpServletRequest(Self.getPageContext().getRequest())
        Self.getFormData()
        Return Self
    End Method
    

    Method getFormData()
        Self.dateType_DateRangeOrderHistoryView = Self.request_DateRangeOrderHistoryView.getParameter(OrderHistoryData_S.jc().DATETYPE)
        Self.preprocessing_DateRangeOrderHistoryView = Self.request_DateRangeOrderHistoryView.getParameter(OrderHistoryData_S.jc().PREPROCESSINGNAME)
        Self.shipped_DateRangeOrderHistoryView = Self.request_DateRangeOrderHistoryView.getParameter(OrderHistoryData_S.jc().SHIPPEDNAME)
        Self.partiallyShipped_DateRangeOrderHistoryView = Self.request_DateRangeOrderHistoryView.getParameter(OrderHistoryData_S.jc().PARTIALLYSHIPPEDNAME)
        Self.processing_DateRangeOrderHistoryView = Self.request_DateRangeOrderHistoryView.getParameter(OrderHistoryData_S.jc().PROCESSINGNAME)
        Self.cancelled_DateRangeOrderHistoryView = Self.request_DateRangeOrderHistoryView.getParameter(OrderHistoryData_S.jc().CANCELLEDNAME)
        Self.fromYear_DateRangeOrderHistoryView = Self.request_DateRangeOrderHistoryView.getParameter(OrderHistoryData_S.jc().FROMYEAR)
        Self.fromMonth_DateRangeOrderHistoryView = Self.request_DateRangeOrderHistoryView.getParameter(OrderHistoryData_S.jc().FROMMONTH)
        Self.fromDay_DateRangeOrderHistoryView = Self.request_DateRangeOrderHistoryView.getParameter(OrderHistoryData_S.jc().FROMDAY)
        Self.fromHour_DateRangeOrderHistoryView = Self.request_DateRangeOrderHistoryView.getParameter(OrderHistoryData_S.jc().FROMHOUR)
        Self.toYear_DateRangeOrderHistoryView = Self.request_DateRangeOrderHistoryView.getParameter(OrderHistoryData_S.jc().TOYEAR)
        Self.toMonth_DateRangeOrderHistoryView = Self.request_DateRangeOrderHistoryView.getParameter(OrderHistoryData_S.jc().TOMONTH)
        Self.toDay_DateRangeOrderHistoryView = Self.request_DateRangeOrderHistoryView.getParameter(OrderHistoryData_S.jc().TODAY)
        Self.toHour_DateRangeOrderHistoryView = Self.request_DateRangeOrderHistoryView.getParameter(OrderHistoryData_S.jc().TOHOUR)
        Self.command_DateRangeOrderHistoryView = Self.request_DateRangeOrderHistoryView.getParameter(GLOBALS2_S.jc().ADMINCOMMAND)
    End Method
    

    Method addDomNodeInterfaces()
        Self.addDomNodeInterface(DomNodeInterface(Self))
    End Method
    

    Method view:String()
        Try
            Self.addDomNodeInterfaces()
            Return Super.view()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view()", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Attempt to View orders in (fromDate=")
                stringBuffer.append(Self.fromDate_DateRangeOrderHistoryView)
                stringBuffer.append(",toDate=")
                stringBuffer.append(Self.toDate_DateRangeOrderHistoryView)
                stringBuffer.append(") and status")
                Self.logUtil_t.putF(stringBuffer.toString(), Self, "view")
            End If
            Local node_l:Node = document_l.createElement(OrderData_S.jc().ORDERS)
            If (Self.preprocessing_DateRangeOrderHistoryView <> Null) And ((Self.preprocessing_DateRangeOrderHistoryView).Compare(Self.ON_DateRangeOrderHistoryView) = 0) Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("Adding Preprocessing Orders", Self, "toXmlNode")
                End If
                Local orderHistoryVector:BasicArrayList = OrderHistoryEntityFactory_S.getInstance().getOrders(OrderHistoryData_S.jc().PREPROCESSING, Self.fromDate_DateRangeOrderHistoryView, Self.toDate_DateRangeOrderHistoryView)
                Local size:Int = orderHistoryVector.size()
                If 1 Then
                    Local index:Int = 0
                    #jl1
                    While index < size
                    Local orderHistory_l:OrderHistory = OrderHistory(orderHistoryVector.get(index))
                    node_l.appendChild(orderHistory_l.toXmlNode(document_l))
                        index :+ 1
                    Wend
                End If
            End If
            If (Self.shipped_DateRangeOrderHistoryView <> Null) And ((Self.shipped_DateRangeOrderHistoryView).Compare(Self.ON_DateRangeOrderHistoryView) = 0) Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("Adding Shipped Orders", Self, "toXmlNode")
                End If
                Local orderHistoryVector:BasicArrayList = OrderHistoryEntityFactory_S.getInstance().getOrders(OrderHistoryData_S.jc().SHIPPED, Self.fromDate_DateRangeOrderHistoryView, Self.toDate_DateRangeOrderHistoryView)
                Local size:Int = orderHistoryVector.size()
                If 1 Then
                    Local index:Int = 0
                    #jl2
                    While index < size
                    Local orderHistory_l:OrderHistory = OrderHistory(orderHistoryVector.get(index))
                    node_l.appendChild(orderHistory_l.toXmlNode(document_l))
                        index :+ 1
                    Wend
                End If
            End If
            If (Self.partiallyShipped_DateRangeOrderHistoryView <> Null) And ((Self.partiallyShipped_DateRangeOrderHistoryView).Compare(Self.ON_DateRangeOrderHistoryView) = 0) Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("Adding Partially Shipped Orders", Self, "toDomNode")
                End If
                Local orderHistoryVector:BasicArrayList = OrderHistoryEntityFactory_S.getInstance().getOrders(OrderHistoryData_S.jc().PARTIALLYSHIPPED, Self.fromDate_DateRangeOrderHistoryView, Self.toDate_DateRangeOrderHistoryView)
                Local size:Int = orderHistoryVector.size()
                If 1 Then
                    Local index:Int = 0
                    #jl3
                    While index < size
                    Local orderHistory_l:OrderHistory = OrderHistory(orderHistoryVector.get(index))
                    node_l.appendChild(orderHistory_l.toXmlNode(document_l))
                        index :+ 1
                    Wend
                End If
            End If
            If (Self.processing_DateRangeOrderHistoryView <> Null) And ((Self.processing_DateRangeOrderHistoryView).Compare(Self.ON_DateRangeOrderHistoryView) = 0) Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("Adding Processing Orders", Self, "toXmlNode")
                End If
                Local orderHistoryVector:BasicArrayList = OrderHistoryEntityFactory_S.getInstance().getOrders(OrderHistoryData_S.jc().PROCESSING, Self.fromDate_DateRangeOrderHistoryView, Self.toDate_DateRangeOrderHistoryView)
                Local size:Int = orderHistoryVector.size()
                If 1 Then
                    Local index:Int = 0
                    #jl4
                    While index < size
                    Local orderHistory_l:OrderHistory = OrderHistory(orderHistoryVector.get(index))
                    node_l.appendChild(orderHistory_l.toXmlNode(document_l))
                        index :+ 1
                    Wend
                End If
            End If
            If (Self.cancelled_DateRangeOrderHistoryView <> Null) And ((Self.cancelled_DateRangeOrderHistoryView).Compare(Self.ON_DateRangeOrderHistoryView) = 0) Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("Adding Cancelled Orders", Self, "view")
                End If
                Local orderHistoryVector:BasicArrayList = OrderHistoryEntityFactory_S.getInstance().getOrders(OrderHistoryData_S.jc().CANCELLED, Self.fromDate_DateRangeOrderHistoryView, Self.toDate_DateRangeOrderHistoryView)
                Local size:Int = orderHistoryVector.size()
                If 1 Then
                    Local index:Int = 0
                    #jl5
                    While index < size
                    Local orderHistory_l:OrderHistory = OrderHistory(orderHistoryVector.get(index))
                    node_l.appendChild(orderHistory_l.toXmlNode(document_l))
                        index :+ 1
                    Wend
                End If
            End If
            node_l.appendChild(ModDomHelper_S.createNameValueNodes(document_l, OrderHistoryData_S.jc().PREPROCESSINGNAME, OrderHistoryData_S.jc().PREPROCESSING))
            node_l.appendChild(ModDomHelper_S.createNameValueNodes(document_l, OrderHistoryData_S.jc().PROCESSINGNAME, OrderHistoryData_S.jc().PROCESSING))
            node_l.appendChild(ModDomHelper_S.createNameValueNodes(document_l, OrderHistoryData_S.jc().CANCELLEDNAME, OrderHistoryData_S.jc().CANCELLED))
            node_l.appendChild(ModDomHelper_S.createNameValueNodes(document_l, OrderHistoryData_S.jc().PARTIALLYSHIPPEDNAME, OrderHistoryData_S.jc().PARTIALLYSHIPPED))
            node_l.appendChild(ModDomHelper_S.createNameValueNodes(document_l, OrderHistoryData_S.jc().SHIPPEDNAME, OrderHistoryData_S.jc().SHIPPED))
            node_l.appendChild(ModDomHelper_S.createNameValueNodes(document_l, GLOBALS2_S.jc().VIEWNAME, GLOBALS2_S.jc().VIEW))
            Return node_l
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().XSLLOGGINGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "toXmlNode", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method isValid:JBoolean()
        Try
            Local isValid:JBoolean = JBoolean_S.jc().TRUE_
            If (Self.dateType_DateRangeOrderHistoryView = Null) Or (((Self.dateType_DateRangeOrderHistoryView).Compare(OrderHistoryData_S.jc().TYPELONG) <> 0) And ((Self.dateType_DateRangeOrderHistoryView).Compare(OrderHistoryData_S.jc().TYPECAESAR) <> 0)) Then
                isValid = JBoolean_S.jc().FALSE_
            End If
            If Self.dateType_DateRangeOrderHistoryView <> Null Then
                If (Self.dateType_DateRangeOrderHistoryView).Compare(OrderHistoryData_S.jc().TYPELONG) = 0 Then
                    Local calendar_l:Calendar = Calendar_S.getInstance()
                    Local currentTime:Long = calendar_l.getTimeInMillis()
                    Local rangeDate:String = StringUtil_S.getInstance().EMPTY_STRING
                    If (Self.command_DateRangeOrderHistoryView).Compare(Self.VIEWORDERSINLASTHOUR_DateRangeOrderHistoryView) = 0 Then
                        Local oneHour:Long = (60:Long * 60:Long) * 1000:Long
                        rangeDate = New JLong.jinit_JLong(oneHour).toString()
                    ElseIf (Self.command_DateRangeOrderHistoryView).Compare(Self.VIEWORDERSINLASTDAY_DateRangeOrderHistoryView) = 0 Then
                        Local oneDay:Long = ((24:Long * 60:Long) * 60:Long) * 1000:Long
                        rangeDate = New JLong.jinit_JLong(oneDay).toString()
                    ElseIf (Self.command_DateRangeOrderHistoryView).Compare(Self.VIEWORDERSINLASTWEEK_DateRangeOrderHistoryView) = 0 Then
                        Local oneWeek:Long = (((7:Long * 24:Long) * 60:Long) * 60:Long) * 1000:Long
                        rangeDate = New JLong.jinit_JLong(oneWeek).toString()
                    ElseIf (Self.command_DateRangeOrderHistoryView).Compare(Self.VIEWORDERSINLAST30DAYS_DateRangeOrderHistoryView) = 0 Then
                        Local thirtyDays:Long = (((30:Long * 24:Long) * 60:Long) * 60:Long) * 1000:Long
                        rangeDate = New JLong.jinit_JLong(thirtyDays).toString()
                    ElseIf (Self.command_DateRangeOrderHistoryView).Compare(Self.VIEWALLORDERS_DateRangeOrderHistoryView) = 0 Then
                        rangeDate = New JLong.jinit_JLong(currentTime).toString()
                    End If
                    Local rangeDateLong:Long = New JLong.jinit_JLong(rangeDate).longValue()
                    Self.fromDate_DateRangeOrderHistoryView = New JLong.jinit_JLong(currentTime - rangeDateLong).toString()
                    Local time:String = JR.newString(New JLong.jinit_JLong(currentTime).toString())
                    Self.toDate_DateRangeOrderHistoryView = time
                ElseIf (Self.dateType_DateRangeOrderHistoryView).Compare(OrderHistoryData_S.jc().TYPECAESAR) = 0 Then
                    Local calendar_l:Calendar = Calendar_S.getInstance()
                    TimeUtil_S.getInstance().setCalendar(calendar_l, Self.fromYear_DateRangeOrderHistoryView, Self.fromMonth_DateRangeOrderHistoryView, Self.fromDay_DateRangeOrderHistoryView, Self.fromHour_DateRangeOrderHistoryView)
                    Self.fromDate_DateRangeOrderHistoryView = New JLong.jinit_JLong(calendar_l.getTimeInMillis()).toString()
                    TimeUtil_S.getInstance().setCalendar(calendar_l, Self.toYear_DateRangeOrderHistoryView, Self.toMonth_DateRangeOrderHistoryView, Self.toDay_DateRangeOrderHistoryView, Self.toHour_DateRangeOrderHistoryView)
                    Self.toDate_DateRangeOrderHistoryView = New JLong.jinit_JLong(calendar_l.getTimeInMillis()).toString()
                End If
                If StringValidationUtil_S.getInstance().isEmpty(Self.toDate_DateRangeOrderHistoryView) Or ((Self.toDate_DateRangeOrderHistoryView).Length > Self.MAXLEN_DateRangeOrderHistoryView) Then
                    isValid = JBoolean_S.jc().FALSE_
                End If
                If StringValidationUtil_S.getInstance().isEmpty(Self.fromDate_DateRangeOrderHistoryView) Or ((Self.fromDate_DateRangeOrderHistoryView).Length > Self.MAXLEN_DateRangeOrderHistoryView) Then
                    isValid = JBoolean_S.jc().FALSE_
                End If
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Attempt to View orders in (fromDate=")
                stringBuffer.append(Self.fromDate_DateRangeOrderHistoryView)
                stringBuffer.append(",toDate=")
                stringBuffer.append(Self.toDate_DateRangeOrderHistoryView)
                stringBuffer.append(")")
                Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.commonStrings_t.IS_VALID)
            End If
            Return isValid
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.put("Exception in validation", Self, Self.commonStrings_t.IS_VALID, e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method toValidationInfoDoc:Document()
        Return Null
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Return Null
    End Method
    

    Method validationInfo:String()
        Try
            Local result:StringMaker = New StringMaker.jinit_StringMaker()
            If (Self.dateType_DateRangeOrderHistoryView = Null) Or (((Self.dateType_DateRangeOrderHistoryView).Compare(OrderHistoryData_S.jc().TYPELONG) <> 0) And ((Self.dateType_DateRangeOrderHistoryView).Compare(OrderHistoryData_S.jc().TYPECAESAR) <> 0)) Then
                result.append("DATETYPE not recognized")
            End If
            If StringValidationUtil_S.getInstance().isEmpty(Self.toDate_DateRangeOrderHistoryView) Or ((Self.toDate_DateRangeOrderHistoryView).Length > Self.MAXLEN_DateRangeOrderHistoryView) Then
                result.append("Invalid To Date")
            End If
            If StringValidationUtil_S.getInstance().isEmpty(Self.fromDate_DateRangeOrderHistoryView) Or ((Self.fromDate_DateRangeOrderHistoryView).Length > Self.MAXLEN_DateRangeOrderHistoryView) Then
                result.append("Invalid From Date")
            End If
            Return result.toString()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to generate validation error info", Self, "validationInfo()", e)
            End If
            Return "Error Getting Validation Info"
        End Try
        Return ""
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Super.getTransformInfoInterface()
    End Method
End Type

Type DateRangeOrderHistoryView_S
    Global jinst:DateRangeOrderHistoryView_S

    Function jc:DateRangeOrderHistoryView_S()
        If jinst = Null Then
            jinst = New DateRangeOrderHistoryView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

